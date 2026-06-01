import SwiftUI

/// Варианты темы приложения
enum AppTheme: String, CaseIterable {
    
    case light = "Светлая"
    case dark = "Тёмная"
    case system = "Системная"
    
    // Соответствующая SwiftUI-схема
    var colorScheme: ColorScheme? {
        switch self {
        case .light:  return .light
        case .dark:   return .dark
        case .system: return nil
        }
    }
}
