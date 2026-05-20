import SwiftUI

struct SettingsView: View {
    
    @State private var isNotificationsOn: Bool = true
    @State private var selectedTheme: String = "Светлая"
    @State private var textSize: Double = 18
    
    let themes = ["Светлая", "Тёмная", "Системная"]
    
    var body: some View {
        NavigationView {
            Form {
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
                        Text("Размер текста")
                        Spacer()
                        Text("\(Int(textSize)) pt")
                            .foregroundColor(.secondary)
                    }
                    
                    Slider(value: $textSize, in: 10...30, step: 1)
                }
            }
            .navigationTitle("Настройки")
        }
    }
}

#Preview {
    SettingsView()
}
