import SwiftUI

struct FlipperIsNotConnectedAlert: View {
    @Binding var isPresented: Bool

    @AppStorage(.selectedTab) var selectedTab: TabView.Tab = .device

    var body: some View {
        VStack(spacing: 24) {
            Image("AppAlertNotConnected")
                .padding(.top, 17)

            VStack(spacing: 4) {
                Text("Flipper не подключён")
                    .font(.system(size: 14, weight: .bold))

                Text("Для установки подключите Flipper Zero")
                    .font(.system(size: 14, weight: .medium))
                    .multilineTextAlignment(.center)
                    .foregroundColor(.black40)
            }
            .padding(.horizontal, 12)

            Button {
                selectedTab = .device
                isPresented = false
            } label: {
                Text("Подключить Flipper")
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
