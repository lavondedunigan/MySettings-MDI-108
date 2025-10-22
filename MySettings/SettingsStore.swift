import SwiftUI

// MARK: - Keys
enum SettingsKeys {
    static let theme = "settings.theme"
    static let fontSize = "settings.fontSize"
    static let accent = "settings.accent"
}

// MARK: Theme
enum Theme: String, CaseIterable, Identifiable {
    case light, dark, system
    var id: String { rawValue }
    
    var title: String {
        switch self {
        case .light: return "Light"
        case .dark: return "Dark"
        case .system: return "System"
        }
    }
    var colorScheme: ColorScheme {
        switch self {
        case .light: return .light
        case .dark: return .dark
        case .system: return nil
        }
    }
}

// MARK: - Accent
enum Accent: String, CaseIterable, Identifiable {
    case orange, blue, green, red
    var id: String { rawValue }
    
    var title: String {
        switch self {
        case .orange: return "Orange"
        case .blue: return "Blue"
        case .green: return "Green"
        case .red: return "Red"
        }
    }
    var swiftUIColor: Color {
        switch self {
        case .orange: return .orange
        case .blue: return .blue
        case .green: return .green
        case .red: return .red
        }
    }
}

// MARK: - Settings Access (optional helper)
struct Settings {
    @AppStorage(SettingsKeys.theme) var themeRaw: String = Theme.system.rawValue
    @AppStorage(SettingsKeys.fontSize) var fontSize: Double = 16
    @AppStorage(SettingsKeys.accent) var accentRaw: String = Accent.orange.rawValue
    
    var theme: Theme {
        get { Theme(rawValue: themeRaw) ?? .system }
        set { themeRaw = newValue.rawValue }
    }
    var accent: Accent {
        get { Accent(rawValue: accentRaw) ?? .orange }
        set { accentRaw = newValue.rawValue }
    }
    }

