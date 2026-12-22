import Core
import SwiftUI

public struct UpdateProgressDescription: View {
    let state: UpdateModel.State.Update.Progress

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

    public init(state: UpdateModel.State.Update.Progress) {
        self.state = state
    }

    public var body: some View {
        Text(description)
            .font(.system(size: 14, weight: .medium))
            .multilineTextAlignment(.center)
            .foregroundColor(.black30)
    }
}
