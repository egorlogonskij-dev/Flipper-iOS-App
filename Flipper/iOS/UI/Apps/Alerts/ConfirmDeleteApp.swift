import Core
import SwiftUI

struct ConfirmDeleteAppAlert: View {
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

            Text("Удалить приложение?")
                .font(.system(size: 14, weight: .bold))

            AlertButtons(
                isPresented: $isPresented,
                text: "Удалить",
                cancel: "Отмена",
                isDestructive: true
            ) {
                onAction()
            }
        }
    }
}
