import SwiftUI

// Copied & Adapted from UI

public struct UpdateProgressDescription: View {
    let state: Update.State.Progress

    var description: String {
        switch state {
        case .downloading:
            return "Скачивание с сервера…"
        case .preparing:
            return "Подготовка к обновлению…"
        case .uploading:
            return "Передача прошивки на Flipper…"
        }
    }

    public init(state: Update.State.Progress) {
        self.state = state
    }

    public var body: some View {
        Text(description)
            .font(.system(size: 14, weight: .medium))
            .multilineTextAlignment(.center)
            .foregroundColor(.black30)
    }
}
