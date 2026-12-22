import Core
import SwiftUI

extension DeviceUpdateCard {
    struct CardNoSDError: View {
        let retry: () -> Void

        var body: some View {
            VStack(spacing: 2) {
                Image("NoSDCard")
                Text("Нет SD-карты")
                    .font(.system(size: 14, weight: .medium))
                HStack {
                    Text("Для обновления вставьте в Flipper карту microSD")
                        .font(.system(size: 14, weight: .medium))
                        .multilineTextAlignment(.center)
                        .foregroundColor(.black30)
                }
                .padding(.horizontal, 12)
            }
            .padding(.vertical, 4)

            Button {
                retry()
            } label: {
                Text("Повторить")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.a2)
            }
            .padding(.bottom, 8)
        }
    }

    struct CardNoInternetError: View {
        let retry: () -> Void

        var body: some View {
            VStack(spacing: 2) {
                Image("NoInternet")
                Text("Нет интернета")
                    .font(.system(size: 14, weight: .medium))
                HStack {
                    Text("Сервер обновлений недоступен")
                        .font(.system(size: 14, weight: .medium))
                        .multilineTextAlignment(.center)
                        .foregroundColor(.black30)
                }
                .padding(.horizontal, 12)
            }
            .padding(.vertical, 4)

            Button {
                retry()
            } label: {
                Text("Повторить")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.a2)
            }
            .padding(.bottom, 8)
        }
    }

    struct CardCantConnectError: View {
        let retry: () -> Void

        var body: some View {
            VStack(spacing: 2) {
                Image("ServerError")
                Text("Не удалось скачать прошивку")
                    .font(.system(size: 14, weight: .medium))
                HStack {
                    Text("Сервер обновлений недоступен")
                        .font(.system(size: 14, weight: .medium))
                        .multilineTextAlignment(.center)
                        .foregroundColor(.black30)
                }
                .padding(.horizontal, 12)
            }
            .padding(.vertical, 4)

            Button {
                retry()
            } label: {
                Text("Повторить")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.a2)
            }
            .padding(.bottom, 8)
        }
    }

    struct CardNoDeviceError: View {
        var body: some View {
            VStack(spacing: 2) {
                Image("UpdateNoDevice")
                Text("Подключите Flipper для проверки обновлений")
                    .font(.system(size: 14, weight: .medium))
                    .multilineTextAlignment(.center)
                    .foregroundColor(.black30)
                    .padding(.horizontal, 12)
            }
            .padding(.top, 26)
            .padding(.bottom, 26)
        }
    }
}
