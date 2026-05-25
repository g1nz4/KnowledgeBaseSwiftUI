import SwiftUI

struct SettingsView: View {
    
    @Environment(\.colorScheme) var colorScheme
    
    @Binding var titleOn: Bool
    @Binding var rowHeight: Double
    
    @State private var isNotificationsOn: Bool = true
    @State private var selectedTheme: String = "Светлая"
    @State private var textSize: Double = 18
    @State private var isChangingRowHeight: Bool = false
    
    let themes = ["Светлая", "Тёмная", "Системная"]
    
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
                    
                    Picker("Тема", selection: $selectedTheme) {
                        ForEach(themes, id: \.self) { theme in
                            Text(theme)
                        }
                    }
                }
                
                Section(header: Text("Отображение")) {
                    HStack {
                        Text("Размер шрифта")
                        Spacer()
                        Text("\(Int(rowHeight)) pt")
                            .foregroundColor(.secondary)
                    }
                    
                    Slider(value: $rowHeight, in: 60...120, step: 2) {
                        isEditing in
                        isChangingRowHeight = isEditing
                    }
                    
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
