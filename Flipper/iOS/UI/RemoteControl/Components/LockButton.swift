import SwiftUI

extension RemoteControlView {
    struct LockButton: View {
        let isLocked: Bool
        let action: () -> Void

        var body: some View {
            VStack(spacing: 8) {
                Button {
                    action()
                } label: {
                    Image(isLocked ? "RemoteUnlock" : "RemoteLock")
                }

                ZStack {
                    Text("Заблокировать Flipper")
                        .opacity(isLocked ? 0 : 1)

                    Text("Разблокировать Flipper")
                        .opacity(isLocked ? 1 : 0)
                }
                .font(.system(size: 12, weight: .medium))
                .foregroundColor(.a1)
            }
        }
    }
}
