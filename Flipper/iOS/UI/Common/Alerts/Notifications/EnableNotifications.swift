import Core
import SwiftUI

struct EnableNotificationsAlert: View {
    @Binding var isPresented: Bool

    var onEnable: () -> Void

    var body: some View {
        VStack(spacing: 24) {
            VStack(spacing: 4) {
                Image("NotificationsAlert")

                Text("Включить уведомления")
                    .font(.system(size: 14, weight: .bold))

                Text("Приложение сообщит о новых версиях прошивки")
                    .font(.system(size: 14, weight: .medium))
                    .multilineTextAlignment(.center)
                    .foregroundColor(.black40)
                    .padding(.horizontal, 12)
            }
            .padding(.top, 25)

            AlertButtons(
                isPresented: $isPresented,
                text: "Включить",
                cancel: "Пропустить"
            ) {
                onEnable()
            }
        }
    }
}
