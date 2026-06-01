import SwiftUI

/// Кастомный пин на карте с фотографией города.
/// Используется внутри GoldenRingMapView как содержимое Annotation.
struct PhotoPinButton: View {
   
    let post: Post
    
    // Является ли этот город текущим выбранным (для увеличения пина)
    let isSelected: Bool
    
    // Показывать ли пин (для анимации появления)
    let showPins: Bool
    
    let isCompleted: Bool
    
    // Действие при нажатии на пин
    let action: () -> Void
    
    @State private var isPressed = false
    
    var body: some View {
        Button {
            // Анимация «нажатия» перед выполнением действия
            withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                isPressed = true
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
                isPressed = false
                action()
            }
        } label: {
            VStack(spacing: 4) {
                // Фото города в кружке
                post.image
                    .resizable()
                    .scaledToFill()
                    .frame(width: 44, height: 44)
                    .clipShape(Circle())
                    .overlay(
                        Circle().stroke(isCompleted ? Color.yellow : Color.white, lineWidth: 2)
                    )
                    .shadow(radius: 3)
                    // Увеличиваем выбранный город
                    .scaleEffect(isSelected ? 1.2 : 1.0)
                    // Небольшое увеличение при нажатии
                    .scaleEffect(isPressed ? 1.1 : 1.0)
                    // Анимация появления пинов
                    .opacity(showPins ? 1 : 0)
                    .offset(y: showPins ? 0 : -10)
            }
        }
        .buttonStyle(.plain)
        // Анимации при изменении состояний
        .animation(.spring(), value: isSelected)
        .animation(.spring(), value: showPins)
    }
}
