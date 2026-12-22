import Core
import SwiftUI

struct AppsOutdatedAppAlert: View {
    @Binding var isPresented: Bool
    let application: Application

    var action: () -> Void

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
                Text("Приложение устарело")
                    .font(.system(size: 14, weight: .bold))

                Text(
                    "Свяжитесь с разработчиком на GitHub и попросите " +
                    "обновить приложение"
                )
                .font(.system(size: 14, weight: .medium))
                .multilineTextAlignment(.center)
                .foregroundColor(.black40)
            }
            .padding(.horizontal, 12)

            Button {
                action()
                isPresented = false
            } label: {
                HStack(spacing: 8) {
                    Image("GitHubButton")

                    Text("Открыть GitHub")
                        .underline()
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(.white)
                }
                .frame(height: 41)
                .frame(maxWidth: .infinity)
                .background(Color.a2)
                .cornerRadius(30)
            }
        }
    }
}
