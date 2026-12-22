import Core
import SwiftUI

struct NotificationsDisabledBanner: View {
    @Binding var isPresented: Bool
    @Environment(\.openURL) var openURL

    var body: some View {
        Banner(
            image: "Warning",
            title: "Уведомления отключены",
            description: "Разрешите уведомления в настройках"
        ) {
            Button("Открыть настройки") {
                isPresented = false
                openURL(.notificationSettings)
            }
        }
    }
}
