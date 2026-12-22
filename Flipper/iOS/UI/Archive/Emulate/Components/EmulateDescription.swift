import Core
import SwiftUI

extension EmulateView {
    struct EmulateDescription: View {
        let item: ArchiveItem
        let status: Device.Status
        let isEmulating: Bool

        var text: String {
            switch status {
            case .connected, .synchronized:
                guard item.status == .synchronized else {
                    return "Перед передачей выполните синхронизацию."
                }
                return item.kind == .subghz ? sendText : emulateText
            case .connecting:
                return "Подключение…"
            case .synchronizing:
                return "Синхронизация…"
            default:
                return "Flipper не подключён"
            }
        }

        var sendText: String {
            if isEmulating {
                return ""
            } else {
                return "Удерживайте для передачи с Flipper"
            }
        }

        var emulateText: String {
            if isEmulating {
                return "Идёт эмуляция на Flipper. Нажмите для остановки"
            } else {
                return ""
            }
        }

        var image: String {
            "WarningSmall"
        }

        var isError: Bool {
            (item.status != .synchronized) ||
            (status != .connected &&
             status != .connecting &&
             status != .synchronized &&
             status != .synchronizing)
        }

        var body: some View {
            HStack(spacing: 4) {
                if isError {
                    Image(image)
                }

                Text(text)
                    .font(.system(size: 11, weight: .medium))
                    .foregroundColor(.black20)
            }
        }
    }
}
