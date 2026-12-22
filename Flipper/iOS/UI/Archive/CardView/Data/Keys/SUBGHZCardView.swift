import Core
import SwiftUI

struct SUBGHZCardView: View {
    @Binding var item: ArchiveItem

    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            PropertyView(
                name: "Протокол:",
                value: "\(item.proto) \(item.bit) бит")
            PropertyView(
                name: "Ключ:",
                value: item.isRaw ? "Необработанные данные" : item.key
            )
        }
    }
}

fileprivate extension ArchiveItem {
    var key: String { properties["Key"] ?? "" }
    var bit: String { properties["Bit"] ?? "" }
    var proto: String { properties["Protocol"] ?? "" }
}
