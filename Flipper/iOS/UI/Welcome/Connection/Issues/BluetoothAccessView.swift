import SwiftUI

struct BluetoothAccessView: View {
    @Environment(\.openURL) private var openURL

    var body: some View {
        VStack(spacing: 12) {
            Spacer()

            Image("BluetoothAccessIssue")

            Text("Разрешите доступ к Bluetooth")
                .font(.system(size: 16, weight: .medium))

            Text(
                """
                Для подключения телефона к Flipper
                нужен доступ к Bluetooth
                """
            )
            .multilineTextAlignment(.center)
            .font(.system(size: 14, weight: .medium))
            .foregroundColor(.black40)

            Button {
                openURL(.settings)
            } label: {
                Text("Открыть настройки")
                    .roundedButtonStyle()
            }
            .padding(.top, 12)

            Spacer()
        }
    }
}
