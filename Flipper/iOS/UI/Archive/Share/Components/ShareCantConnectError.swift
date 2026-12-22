import SwiftUI

extension ShareView {
    struct CantConnectError: View {
        var action: () -> Void

        var body: some View {
            VStack(spacing: 2) {
                Image("SharingCantConnect")
                    .resizable()
                    .frame(width: 84, height: 48)
                Text("Сервер недоступен")
                    .font(.system(size: 14, weight: .medium))
                Text("Не удалось поделиться ссылкой")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(.black40)
                Button {
                    action()
                } label: {
                    Text("Повторить")
                        .font(.system(size: 16, weight: .medium))
                }
            }
        }
    }
}
