import SwiftUI

struct FlipperIsBusyAlert: View {
    @Binding var isPresented: Bool
    let goToRemote: () -> Void

    var body: some View {
        VStack(spacing: 24) {
            Image("FlipperBusy")
                .padding(.top, 17)

            VStack(spacing: 4) {
                Text("Flipper занят")
                    .font(.system(size: 14, weight: .bold))

                Text("Чтобы продолжить, закройте приложение на Flipper")
                    .font(.system(size: 14, weight: .medium))
                    .multilineTextAlignment(.center)
                    .foregroundColor(.black40)
            }
            .padding(.horizontal, 12)

            Button {
                isPresented = false
                goToRemote()
            } label: {
                Text("К управлению")
                    .frame(height: 41)
                    .frame(maxWidth: .infinity)
                    .font(.system(size: 14, weight: .bold))
                    .foregroundColor(.white)
                    .background(Color.a2)
                    .cornerRadius(30)
            }
        }
    }
}
