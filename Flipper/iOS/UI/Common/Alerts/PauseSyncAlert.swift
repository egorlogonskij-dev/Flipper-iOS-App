import SwiftUI

struct PauseSyncAlert: View {
    @Binding var isPresented: Bool
    var onAction: () -> Void

    var body: some View {
        VStack(spacing: 24) {
            VStack(spacing: 4) {
                Text("Приостановить синхронизацию?")
                    .font(.system(size: 14, weight: .bold))

                Text(
                    "Эта функция недоступна во время " +
                    "синхронизации. Дождитесь окончания или нажмите паузу."
                )
                .font(.system(size: 14, weight: .medium))
                .multilineTextAlignment(.center)
                .foregroundColor(.black40)
                .padding(.horizontal, 12)
            }
            .padding(.top, 25)

            AlertButtons(
                isPresented: $isPresented,
                text: "Приостановить и продолжить",
                cancel: "Отмена"
            ) {
                onAction()
            }
        }
    }
}
