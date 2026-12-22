import AppIntents
@preconcurrency import Core
import Foundation

@available(iOS 16, *)
struct SendArchivedItem: AppIntent {
    static let title: LocalizedStringResource =
        "Отправка или эмуляция из архива"
    static let description: IntentDescription = .init(
        "Отправьте или эмулируйте элемент архива с помощью Flipper.",
        categoryName: "Архив"
    )

    static var parameterSummary: some ParameterSummary {
        Summary("Эмулировать или отправить \(\.$archivedItem)")
    }

    private let dependencies = Dependencies.shared

    @Parameter(
        title: "Элемент архива",
        description: "Элемент из архива Flipper.",
        requestValueDialog: "Выберите элемент для эмуляции или отправки"
    )
    var archivedItem: ArchivedItemEntity

    func perform() async throws -> some ProvidesDialog {
        guard let item = await dependencies.archiveModel.items.first(
            where: { $0.id.description == archivedItem.id }
        ) else {
            return .result(dialog:
                "В архиве Flipper нет элемента «\(archivedItem.name)»."
            )
        }

        guard await dependencies.device.status == .connected else {
            return .result(dialog:
                """
                Нет связи с Flipper. Проверьте, включён ли Bluetooth \
                на телефоне и на Flipper.
                """
            )
        }

        await dependencies.emulate.startEmulate(item, item.defaultConfig)
        try await Task.sleep(milliseconds: item.duration)

        guard await dependencies.emulate.state != .locked else {
            return .result(dialog:
                "Flipper занят. Закройте приложение на нём и повторите попытку."
            )
        }

        if [.rfid, .nfc, .ibutton].contains(item.kind) {
            return .result(dialog: "Начата эмуляция «\(archivedItem.name)».")
        }

        await dependencies.emulate.stopEmulate()
        return .result(dialog: "Отправлено «\(archivedItem.name)».")
    }
}
