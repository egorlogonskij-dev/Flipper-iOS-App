import SwiftUI

struct NotSupportedFeatureAlert: View {
    @Binding var isPresented: Bool

    @AppStorage(.selectedTab) var selectedTab: TabView.Tab = .device

    var body: some View {
        VStack(spacing: 24) {
            Image("OutdatedFirmware")
                .padding(.top, 16)

            VStack(spacing: 4) {
                Text("Прошивка Flipper не поддерживается")
                    .font(.system(size: 14, weight: .bold))
                    .multilineTextAlignment(.center)

                Text("Для этой функции нужна " +
                     "последняя версия прошивки Flipper")
                .font(.system(size: 14, weight: .medium))
                .multilineTextAlignment(.center)
                .foregroundColor(.black40)
            }
            .padding(.horizontal, 12)

            Button {
                selectedTab = .device
                isPresented = false
            } label: {
                Text("Перейти к обновлению")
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
