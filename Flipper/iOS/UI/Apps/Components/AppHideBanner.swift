import SwiftUI

struct AppHideBanner: View {
    @Binding var isPresented: Bool
    var undo: () -> Void

    var body: some View {
        Banner(
            image: "Done",
            title: "Приложение скрыто",
            description: "Приложение больше не будет отображаться"
        ) {
            Button("Отменить") {
                isPresented = false
                undo()
            }
        }
    }
}
