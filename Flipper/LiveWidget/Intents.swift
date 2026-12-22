import Foundation
import AppIntents
import WidgetKit

struct EmulateIntent: LiveActivityIntent {
    static var title: LocalizedStringResource { "Эмулировать ключ" }

    @Parameter(title: "Ключ из архива")
    var entity: KeyEntity

    init() {
        entity = .invalid
    }

    init(entity: KeyEntity) {
        self.entity = entity
    }

    func perform() async throws -> Never {
        fatalError()
    }
}
