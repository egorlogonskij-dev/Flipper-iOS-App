import Core
import SwiftUI

struct NotificationsEnabledBanner: View {
    @Binding var isPresented: Bool

    var body: some View {
        Banner(
            image: "Done",
            title: "Уведомления включены",
            description: "Вы будете получать уведомления о новых прошивках"
        )
    }
}
