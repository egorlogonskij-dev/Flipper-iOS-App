import AppIntents
import Foundation

@available(iOS 16.0, *)
struct FlipperShortcuts: AppShortcutsProvider {
    static let shortcutTileColor: ShortcutTileColor = .orange

    static var appShortcuts: [AppShortcut] {
        AppShortcut(
            intent: SendArchivedItem(),
            phrases: [
                "\(.applicationName) отправь элемент",
                "\(.applicationName) эмулируй элемент",
                "Отправить элемент из \(.applicationName)",
                "Эмулировать элемент на \(.applicationName)"
            ]
        )
        AppShortcut(
            intent: PlayAlert(),
            phrases: [
                "Найти \(.applicationName)",
                "Где мой \(.applicationName)"
            ]
        )
    }
}
