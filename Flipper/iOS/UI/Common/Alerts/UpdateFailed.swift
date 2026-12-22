import SwiftUI

struct UpdateFailedAlert: View {
    @Binding var isPresented: Bool

    let firmwareVersion: String

    var message: AttributedString {
        var version = AttributedString(firmwareVersion)
        version.foregroundColor = .primary
        var message = AttributedString(
            " не установлена на Flipper." +
            " Повторите попытку")
        message.foregroundColor = .init(uiColor: .init(.black40))
        return version + message
    }

    var body: some View {
        VStack(spacing: 0) {
            Image("UpdateFailed")
                .padding(.top, 17)

            Text("Не удалось обновить")
                .font(.system(size: 14, weight: .bold))
                .foregroundColor(.sRed)
                .padding(.top, 24)

            Text(message)
                .font(.system(size: 14, weight: .medium))
                .multilineTextAlignment(.center)
                .padding(.horizontal, 12)
                .padding(.top, 4)

            Button {
                isPresented = false
            } label: {
                Text("Понятно")
                    .frame(height: 41)
                    .frame(maxWidth: .infinity)
                    .font(.system(size: 14, weight: .bold))
                    .foregroundColor(.white)
                    .background(Color.a2)
                    .cornerRadius(30)
            }
            .padding(.top, 24)
        }
    }
}
