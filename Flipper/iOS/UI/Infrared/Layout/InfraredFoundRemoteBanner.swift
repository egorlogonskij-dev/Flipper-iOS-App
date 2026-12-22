import SwiftUI

extension InfraredView {
    struct RemoteFoundBanner: View {
        var body: some View {
            Banner(
                image: "Done",
                title: "Пульт найден",
                description: "Этот пульт должен подойти к вашему устройству"
            )
        }
    }
}
