import SwiftUI

extension ShareView {
    struct NoInternetError: View {
        var body: some View {
            VStack(spacing: 2) {
                Image("SharingNoInternet")
                    .resizable()
                    .frame(width: 83, height: 48)
                Text("Нет интернета")
                    .font(.system(size: 14, weight: .medium))
                Text("Не удалось поделиться ссылкой")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(.black40)
            }
        }
    }
}
