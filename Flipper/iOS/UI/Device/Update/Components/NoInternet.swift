import SwiftUI

extension DeviceUpdateView {
    struct NoInternetView: View {
        var retry: () -> Void

        var body: some View {
            VStack(spacing: 0) {
                Image("ServerError")

                Text("Не удалось скачать прошивку")
                    .font(.system(size: 14, weight: .medium))
                    .padding(.top, 6)

                Text("Сервер обновлений недоступен")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(.black30)
                    .padding(.top, 4)

                Button {
                    retry()
                } label: {
                    Text("Повторить")
                        .font(.system(size: 16, weight: .medium))
                }
                .padding(.top, 12)
            }
            .padding(.horizontal, 24)
        }
    }
}
