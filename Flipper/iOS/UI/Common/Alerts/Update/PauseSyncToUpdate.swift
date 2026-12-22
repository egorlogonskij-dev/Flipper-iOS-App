import Core
import SwiftUI

struct PauseSyncToUpdateAlert: View {
    @Binding var isPresented: Bool
    let installedVersion: Update.Version
    let availableVersion: Update.Version
    var onAction: () -> Void

    var isSameChannel: Bool {
        installedVersion.channel == availableVersion.channel
    }

    var messageAction: String {
        isSameChannel ? "обновить прошивку до" : "установить прошивку"
    }

    var buttonAction: String {
        isSameChannel ? "Обновить" : "Установить"
    }

    var message: AttributedString {
        var message = AttributedString(
            "Нельзя \(messageAction) \(availableVersion) во время " +
            "синхронизации. Дождитесь окончания или нажмите паузу.")
        if let range = message.range(of: "\(availableVersion)") {
            message[range].foregroundColor = availableVersion.color
        }
        return message
    }

    var body: some View {
        VStack(spacing: 24) {
            VStack(spacing: 4) {
                Text("Приостановить синхронизацию?")
                    .font(.system(size: 14, weight: .bold))

                Text(message)
                    .font(.system(size: 14, weight: .medium))
                    .multilineTextAlignment(.center)
                    .foregroundColor(.black40)
                    .padding(.horizontal, 12)
            }
            .padding(.top, 25)

            AlertButtons(
                isPresented: $isPresented,
                text: "Приостановить и \(buttonAction.lowercased())",
                cancel: "Отмена"
            ) {
                onAction()
            }
        }
    }
}
