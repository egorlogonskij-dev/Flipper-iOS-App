import SwiftUI

struct InfraredHowToUseDialog: View {
    @Environment(\.colorScheme) private var colorScheme

    @Binding var isPresented: Bool
    let type: `Type`

    enum `Type` {
        case fff
        case library
    }

    private var descriptionColor: Color {
        switch colorScheme {
        case .light: .black40
        default: .black30
        }
    }

    private var image: String {
        switch type {
        case .fff: "InfraredHowToFFF"
        case .library: "InfraredHowToRemoteLibrary"
        }
    }

    var body: some View {
        VStack(spacing: 24) {
            Image(image)
                .padding(.top, 16)

            VStack(spacing: 4) {
                Text("Как пользоваться")
                    .font(.system(size: 14, weight: .bold))

                Text("Направьте Flipper Zero на устройство. Чтобы отправить " +
                     "сигнал, нажмите или удерживайте кнопку на телефоне")
                    .font(.system(size: 14, weight: .medium))
                    .multilineTextAlignment(.center)
                    .foregroundColor(descriptionColor)
            }
            .padding(.horizontal, 12)

            Button {
                isPresented = false
            } label: {
                Text("Понятно")
                    .frame(height: 41)
                    .frame(maxWidth: .infinity)
                    .font(.system(size: 14, weight: .bold))
                    .foregroundColor(.white)
                    .background(Color.a2)
                    .cornerRadius(30)
            }
        }
    }
}
