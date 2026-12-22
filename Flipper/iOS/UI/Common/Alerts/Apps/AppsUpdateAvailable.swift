import Core
import SwiftUI

struct AppsUpdateAvailableBanner: View {
    @Binding var isPresented: Bool

    @EnvironmentObject var router: Router

    var image: Image {
        Image("AppsUpdate")
            .renderingMode(.template)
    }

    var body: some View {
        Banner(
            image: image,
            title: "Обновление приложений",
            description: "На Flipper есть приложения, которые нужно обновить"
        ) {
            Button("К обновлению") {
                isPresented = false
                router.showApps.send()
            }
        }
    }
}
