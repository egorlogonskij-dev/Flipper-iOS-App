import Core
import SwiftUI

struct InfraredFlipperNotConnectedError: View {
    @AppStorage(.selectedTab) var selectedTab: TabView.Tab = .device

    var body: some View {
        VStack(spacing: 12) {
            VStack(spacing: 4) {
                Image("AppAlertNotConnected")

                Text("Flipper не подключён")
                    .font(.system(size: 12, weight: .bold))
                    .multilineTextAlignment(.center)

                Text("Чтобы пользоваться пультом, подключите Flipper")
                    .font(.system(size: 12, weight: .medium))
                    .multilineTextAlignment(.center)
                    .foregroundColor(.black40)
            }

            Button {
                selectedTab = .device
            } label: {
                Text("Подключить Flipper")
                    .font(.system(size: 14, weight: .bold))
                    .foregroundColor(.a2)
            }
        }
    }
}
