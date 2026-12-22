import Core
import SwiftUI

struct IButtonCardView: View {
    @Binding var item: ArchiveItem

    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            PropertyView(name: "Тип ключа:", value: item.type)
            PropertyView(name: "Данные:", value: item.key)
        }
    }
}

fileprivate extension ArchiveItem {
    var key: String { properties["Data"] ?? "" }
    var type: String { properties["Key type"] ?? "" }
}
