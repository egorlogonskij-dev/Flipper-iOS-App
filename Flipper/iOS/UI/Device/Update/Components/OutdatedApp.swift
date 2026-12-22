import SwiftUI

extension DeviceUpdateView {
    // MARK: Not used
    struct OutdatedAppView: View {
        @Environment(\.openURL) private var openURL

        var body: some View {
            VStack(spacing: 0) {
                Image("OutdatedApp")

                Text("Приложение устарело")
                    .font(.system(size: 14, weight: .medium))
                    .padding(.top, 12)

                Text(
                    "Чтобы установить прошивку на Flipper, " +
                    "обновите приложение до последней версии"
                )
                .font(.system(size: 14, weight: .medium))
                .multilineTextAlignment(.center)
                .foregroundColor(.black30)
                .padding(.top, 4)

                Button {
                    openURL(.appStore)
                } label: {
                    Text("Открыть App Store")
                        .font(.system(size: 16, weight: .medium))
                }
                .padding(.top, 12)
            }
            .padding(.horizontal, 24)
            .padding(.top, 38)
        }
    }
}
