import Core
import SwiftUI

struct ConfirmHideAppAlert: View {
    @Binding var isPresented: Bool
    let application: Application

    var onAction: () -> Void

    var body: some View {
        VStack(spacing: 24) {
            VStack(alignment: .center) {
                AppRow.IconNameCategory(application: application)
                    .padding(16)
            }
            .frame(maxWidth: .infinity)
            .background(Color("AppAlertBackground"))
            .cornerRadius(12)
            .padding(.top, 24)

            VStack(spacing: 4) {
                Text("Скрыть приложение?")
                    .font(.system(size: 14, weight: .bold))

                Text("Приложение больше не будет отображаться")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(.black40)
            }

            AlertButtons(
                isPresented: $isPresented,
                text: "Скрыть",
                cancel: "Отмена",
                isDestructive: true
            ) {
                onAction()
            }
        }
    }
}
