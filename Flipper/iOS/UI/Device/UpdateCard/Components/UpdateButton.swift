import Core
import SwiftUI

struct UpdateButton: View {
    let state: UpdateModel.State.Ready
    var action: () -> Void

    var title: String {
        switch state {
        case .noUpdates: return "НЕТ ОБНОВЛЕНИЙ"
        case .versionUpdate: return "ОБНОВИТЬ"
        case .channelUpdate: return "УСТАНОВИТЬ"
        }
    }

    var color: Color {
        switch state {
        case .noUpdates: return .black20
        case .versionUpdate: return .sGreenUpdate
        case .channelUpdate: return .a1
        }
    }

    var body: some View {
        Button {
            action()
        } label: {
            HStack {
                Spacer()
                Text(title)
                    .lineLimit(1)
                    .minimumScaleFactor(0.68)
                    .padding(.horizontal, 4)
                    .foregroundColor(.white)
                    .font(.born2bSportyV2(size: 40))
                Spacer()
            }
            .frame(height: 46)
            .frame(maxWidth: .infinity)
            .background(color)
            .cornerRadius(9)
            .padding(.horizontal, 12)
            .padding(.top, 12)
        }
        // .disabled(viewModel.state == .noUpdates)
    }
}
