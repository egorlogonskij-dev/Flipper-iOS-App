import SwiftUI

struct TransmissionRestrictedAlert: View {
    @Binding var isPresented: Bool

    var body: some View {
        VStack(spacing: 0) {
            Image("FlipperAlert")
                .renderingMode(.template)
                .foregroundColor(.blackBlack20)
                .aspectRatio(contentMode: .fit)
                .padding(.top, 17)

            Text("Передача заблокирована")
                .font(.system(size: 14, weight: .bold))
                .padding(.top, 25)

            Text("В вашем регионе передача на этой частоте ограничена")
                .font(.system(size: 14, weight: .medium))
                .multilineTextAlignment(.center)
                .foregroundColor(.black40)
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
