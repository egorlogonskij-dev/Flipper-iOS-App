import SwiftUI

struct ScanTimeoutView: View {
    var retry: () -> Void

    var body: some View {
        VStack(spacing: 12) {
            Spacer()

            Image("NoDeviceFoundIssue")

            Text("Устройства Flipper не найдены")
                .font(.system(size: 16, weight: .medium))

            Text(
                """
                Проверьте Bluetooth на Flipper
                и повторите попытку
                """
            )
            .multilineTextAlignment(.center)
            .font(.system(size: 14, weight: .medium))
            .foregroundColor(.black40)

            Button {
                retry()
            } label: {
                Text("Повторить")
                    .roundedButtonStyle()
            }
            .padding(.top, 12)

            Spacer()
            Spacer()
        }
    }
}
