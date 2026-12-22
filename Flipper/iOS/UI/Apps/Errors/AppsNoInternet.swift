import SwiftUI

struct AppsNoInternetView: View {
    var retry: () -> Void

    var body: some View {
        VStack(spacing: 12) {
            VStack(spacing: 4) {
                Image("NoInternet")

                Text("Нет интернета")
                    .font(.system(size: 12, weight: .bold))
                    .multilineTextAlignment(.center)

                Text("Для каталога включите мобильные данные или Wi-Fi")
                    .font(.system(size: 12, weight: .medium))
                    .multilineTextAlignment(.center)
                    .foregroundColor(.black40)
            }

            Button {
                retry()
            } label: {
                Text("Повторить")
                    .font(.system(size: 14, weight: .bold))
                    .foregroundColor(.a2)
            }
        }
    }
}
