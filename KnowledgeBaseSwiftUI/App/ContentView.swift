import SwiftUI

/// Главный экран приложения с табами
struct ContentView: View {
    
    /// Показывать ли заголовок в навигации на экране списка городов
    @AppStorage("navigationTitleOn") private var titleOn: Bool = true
    
    /// Высота строки списка городов (изменяется на экране настроек)
    @AppStorage("rowHeight") private var rowHeight: Double = 80.0
    
    /// Общий стор для всего приложения
    @StateObject private var checklistStore = ChecklistStore()
    
    var body: some View {
        TabView {
            // Вкладка 1: список городов Золотого кольца
            InfoView(titleOn: titleOn, rowHeight: rowHeight)
                .tabItem {
                    Label("Инфо", systemImage: "info")
                }
            
            // Вкладка 2: интерактивная карта маршрута
            NavigationView {
                GoldenRingMapView()
            }
            .tabItem {
                Label("Карта", systemImage: "map")
            }
            
            // Вкладка 3: настройки приложения
            SettingsView(titleOn: $titleOn, rowHeight: $rowHeight)
            .tabItem {
                Label("Настройки", systemImage: "gearshape")
            }
        }
    }
}

#Preview {
    ContentView()
}
