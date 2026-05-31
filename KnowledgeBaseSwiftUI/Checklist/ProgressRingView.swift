import SwiftUI

/// Круговой прогресс вокруг картинки 
struct ProgressRingView: View {
   
    // Значение прогресса 0...1
    let progress: Double
    
    // Картинка, внутри кольца (фото города)
    let image: Image
    
    // Диаметр картинки
    let size: CGFloat
    
    // Толщина кольца
    let ringWidth: CGFloat = 10
    
    var body: some View {
        ZStack {
            // Фото
            image
                .resizable()
                .scaledToFill()
                .frame(width: size, height: size)
                .clipShape(Circle())
            
            // Фоновое кольцо
            Circle()
                .stroke(Color.gray.opacity(0.2), lineWidth: ringWidth)
                .frame(width: size + ringWidth * 2,
                       height: size + ringWidth * 2)
            
            // Прогресс
            Circle()
                .trim(from: 0, to: progress)
                .stroke(
                    AngularGradient(
                        gradient: Gradient(colors: [.yellow, .orange]),
                        center: .center
                    ),
                   style: StrokeStyle(lineWidth: ringWidth, lineCap: .round)
                )
                .rotationEffect(.degrees(-90))
                .frame(width: size + ringWidth * 2,
                       height: size + ringWidth * 2)
                .animation(.easeInOut, value: progress)
        }
    }
}

#Preview {
    ProgressRingView(
        progress: 0.6,
        image: Image("01"),
        size: 150
    )
}
