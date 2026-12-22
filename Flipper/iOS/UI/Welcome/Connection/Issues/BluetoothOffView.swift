import SwiftUI

struct BluetoothOffView: View {
    @Environment(\.openURL) private var openURL

    var body: some View {
        VStack(spacing: 12) {
            Spacer()

            Image("BluetoothOffIssue")

            Text("Включите Bluetooth")
                .font(.system(size: 16, weight: .medium))

            Text("На телефоне выключен Bluetooth")
                .multilineTextAlignment(.center)
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(.black40)

            Button {
                openURL(.systemSettings)
            } label: {
                Text("Открыть настройки")
                    .roundedButtonStyle()
            }
            .padding(.top, 12)

            Spacer()
        }
    }
}
