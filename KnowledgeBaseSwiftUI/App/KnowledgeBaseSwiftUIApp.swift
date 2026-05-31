import SwiftUI

/// Точка входа в приложение «Золотое кольцо России».
@main
struct KnowledgeBaseSwiftUIApp: App {
    
    // Храним выбранную тему
    @AppStorage("selectedTheme") private var selectedThemeRaw: String = AppTheme.system.rawValue
    
    // Текущая тема
    private var currentTheme: AppTheme {
        AppTheme(rawValue: selectedThemeRaw) ?? .system
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
            // Применить тему ко всему дереву вью
            .preferredColorScheme(currentTheme.colorScheme)
        }
    }
}
