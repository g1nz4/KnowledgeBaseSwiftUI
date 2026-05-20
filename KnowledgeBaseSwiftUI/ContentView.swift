import SwiftUI

struct ContentView: View {
    
    var body: some View {
        TabView {
            InfoView()
                .tabItem {
                    Label("Маршруты", systemImage: "location")
                }
            
            HelloView()
                .tabItem {
                    Label("Hello", systemImage: "hand.wave")
                }
            
            SettingsView()
                .tabItem {
                    Label("Настройки", systemImage: "gearshape")
                }
        }
    }
}

#Preview {
    ContentView()
}
