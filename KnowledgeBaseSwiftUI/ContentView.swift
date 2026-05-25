import SwiftUI

struct ContentView: View {
    
    @AppStorage("navigationTitleOn") private var titleOn: Bool = true
    @AppStorage("rowHeight") private var rowHeight: Double = 80.0
    
    var body: some View {
        TabView {
            InfoView(titleOn: titleOn, rowHeight: rowHeight)
                .tabItem {
                    Label("Маршруты", systemImage: "location")
                }
            
            HelloView()
                .tabItem {
                    Label("Hello", systemImage: "hand.wave")
                }
            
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
