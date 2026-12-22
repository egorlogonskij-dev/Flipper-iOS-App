import SwiftUI

extension DeviceUpdateView {
    struct StorageErrorView: View {
        @Environment(\.openURL) private var openURL

        var text: String {
            "Внутренняя память Flipper заполнена или повреждена. " +
            "Освободите место или попробуйте " +
            "сбросить настройки устройства до заводских."
        }

        var body: some View {
            VStack(spacing: 18) {
                Text(text)
                    .font(.system(size: 14, weight: .medium))
                    .multilineTextAlignment(.center)

                Button {
                    openURL(.helpToFactoryReset)
                } label: {
                    Text("Как сбросить настройки")
                        .font(.system(size: 14, weight: .medium))
                        .underline()
                }
            }
            .padding(.horizontal, 24)
        }
    }
}
