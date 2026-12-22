import SwiftUI

struct OutdatedMobileCard: View {
    @Environment(\.openURL) private var openURL

    var body: some View {
        Card {
            VStack(spacing: 0) {
                Image("OutdatedMobile")

                Text("Приложение устарело")
                    .font(.system(size: 14, weight: .medium))
                    .multilineTextAlignment(.center)
                    .padding(.top, 4)

                Text(
                    "Для подключения к Flipper обновите приложение"
                )
                .font(.system(size: 14, weight: .medium))
                .multilineTextAlignment(.center)
                .foregroundColor(.black40)
                .padding(.top, 2)

                Button {
                    openURL(.appStore)
                } label: {
                    Text("Открыть App Store")
                }
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(.a2)
                .padding(.top, 8)
            }
            .frame(maxWidth: .infinity)
            .padding(12)
        }
    }
}
