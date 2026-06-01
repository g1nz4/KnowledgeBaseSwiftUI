import SwiftUI

/// Экран настроек приложения.
/// Позволяет:
///  - посмотреть текущую системную тему (light/dark),
///  - включать/выключать заголовок у списка городов,
///  - управлять «фиктивными» настройками (уведомления, тема),
///  - настраивать высоту строки списка с наглядным примером.
struct SettingsView: View {

    // Текущая системная цветовая схема (для информационного текста)
    @Environment(\.colorScheme) var colorScheme
    
    // Привязка к настройке отображения заголовка списка
    @Binding var titleOn: Bool
    
    // Привязка к высоте строки списка городов
    @Binding var rowHeight: Double
    
    // Флаг «уведомления включены» (локальное состояние, для примера)
    @State private var isNotificationsOn: Bool = true
    
    // Выбранная тема оформления
    @AppStorage("selectedTheme") private var selectedThemeRaw: String = AppTheme.system.rawValue
    
    // Размер текста
    @AppStorage("textSize") private var textSize: Double = 18
    
    // Флаг редактирования высоты строки
    @State private var isChangingRowHeight: Bool = false
    
    let themes: [AppTheme] = AppTheme.allCases
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Система")) {
                    Text(colorScheme == .light
                         ? "Light Theme enabled"
                         : "Dark Theme enabled")
                }
                
                Section(header: Text("Управление заголовком")) {
                    Toggle("Navigation title", isOn: $titleOn)
                    
                    if titleOn {
                        Text("Navigation title enabled").foregroundColor(.secondary)
                    }
                }
                
                Section(header: Text("Общие")) {
                    Toggle("Уведомления", isOn: $isNotificationsOn)
                    
                    Picker("Тема", selection: $selectedThemeRaw) {
                        ForEach(themes,id: \.rawValue) { theme in
                            Text(theme.rawValue).tag(theme.rawValue)
                        }
                    }
                }
                
                Section(header: Text("Отображение")) {
                    HStack {
                        Text("Размер шрифта")
                        Spacer()
                        Text("\(Int(rowHeight * 0.25)) pt")
                            .foregroundColor(.secondary)
                    }
                    
                    // Слайдер, меняющий высоту строки в InfoView
                    Slider(value: $rowHeight, in: 60...120, step: 1) {
                        isEditing in
                        isChangingRowHeight = isEditing
                    }
                    
                    // Превью строки списка с текущей высотой rowHeight
                    if isChangingRowHeight {
                        InfoRow(post: Post.posts[0], rowHeight: rowHeight)
                            .padding(.top, 8)
                    }
                }
            }
            .navigationTitle("Настройки")
        }
    }
}

#Preview {
    SettingsView(titleOn: .constant(true), rowHeight: .constant(80.0))
}
