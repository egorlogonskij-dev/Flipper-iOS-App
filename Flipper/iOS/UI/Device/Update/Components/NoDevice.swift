import SwiftUI

extension DeviceUpdateView {
    struct NoDeviceView: View {
        @Environment(\.openURL) private var openURL

        var body: some View {
            VStack(spacing: 0) {
                Image("NoDeviceAlert")

                Text("Не удалось подключиться к Flipper")
                    .font(.system(size: 14, weight: .medium))
                    .padding(.top, 6)

                VStack(alignment: .leading, spacing: 14) {
                    HStack {
                        Text("1.")
                        Text("Проверьте подключение к Flipper по Bluetooth")
                    }
                    HStack {
                        Text("2.")
                        Text("Убедитесь, что Flipper включён")
                    }
                    HStack(alignment: .top) {
                        Text("3.")
                        Text(
                            "Если Flipper не отвечает, перезагрузите его и " +
                            "подключитесь к приложению по Bluetooth")
                    }
                    HStack {
                        Text("4.")
                        Text("Повторить обновление")
                    }
                }
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(.black30)
                .padding(.top, 14)

                Button {
                    openURL(.helpToReboot)
                } label: {
                    Text("Подробнее")
                        .font(.system(size: 14, weight: .medium))
                        .underline()
                }
                .padding(.top, 14)
            }
            .padding(.horizontal, 24)
        }
    }
}
