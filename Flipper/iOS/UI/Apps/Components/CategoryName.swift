import Core
import SwiftUI

struct CategoryName: View {
    let name: String?

    init(_ name: String?) {
        self.name = name
    }

    @Environment(\.colorScheme) var colorScheme

    private var color: Color {
        switch colorScheme {
        case .dark: return .black40
        default: return .black60
        }
    }

    static func displayTitle(_ name: String?) -> String {
        guard let name else { return "Неизвестно" }
        switch name.lowercased() {
        case "games": return "Игры"
        case "tools": return "Инструменты"
        case "utilities": return "Утилиты"
        case "media": return "Медиа"
        case "music": return "Музыка"
        case "infrared": return "ИК-пульты"
        case "other", "misc": return "Прочее"
        case "settings": return "Настройки"
        case "examples": return "Примеры"
        default: return name
        }
    }

    var body: some View {
        Text(Self.displayTitle(name))
            .foregroundColor(color)
            .lineLimit(1)
    }
}
