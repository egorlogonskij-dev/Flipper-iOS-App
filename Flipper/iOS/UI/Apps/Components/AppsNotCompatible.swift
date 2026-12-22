import SwiftUI

struct AppsNotCompatibleFirmware: View {
    @AppStorage(.selectedTab) var selectedTab: TabView.Tab = .device

    var description: AttributedString {
        var string: AttributedString = "Для каталога установите на Flipper " +
            "последнюю версию прошивки из канала Release"

        if let range = string.range(of: "Release") {
            string[range].foregroundColor = .sGreenUpdate
        }

        return string
    }

    var body: some View {
        VStack(spacing: 12) {
            VStack(spacing: 4) {
                Text("Несовместимо с вашей прошивкой")
                    .font(.system(size: 14, weight: .bold))

                Text(description)
                    .font(.system(size: 14, weight: .medium))
            }
            .multilineTextAlignment(.center)

            Button {
                selectedTab = .device
            } label: {
                Text("Перейти к обновлению")
                    .font(.system(size: 14, weight: .bold))
                    .foregroundColor(.a2)
            }
        }
    }
}
