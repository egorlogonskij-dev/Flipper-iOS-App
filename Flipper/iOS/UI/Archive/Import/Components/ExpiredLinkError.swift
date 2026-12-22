import SwiftUI

extension ImportView {
    struct ExpiredLinkError: View {
        var body: some View {
            VStack(spacing: 8) {
                Image("SharingExpiredLink")
                    .resizable()
                    .frame(width: 101, height: 60)

                VStack(spacing: 4) {
                    Text("Срок действия ссылки истёк")
                        .font(.system(size: 14, weight: .medium))
                    Text("Не удалось импортировать файл по ссылке")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.black30)
                }
            }
        }
    }
}
