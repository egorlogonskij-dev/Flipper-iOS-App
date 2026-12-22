import SwiftUI

struct HelpView: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack {
            HStack(alignment: .top, spacing: 8) {
                Spacer()
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "xmark")
                }
                .font(.system(size: 20, weight: .medium))
                .foregroundColor(.primary)
            }
            .padding([.top, .trailing], 18)

            Text("Не удаётся найти Flipper?")
                .font(.system(size: 22, weight: .bold))
                .padding(.top, 16)
                .padding(.bottom, 20)

            ScrollView {
                list
            }
            .padding(.leading, 14)
            .padding(.trailing, 12)

            Spacer()
        }
    }

    var list: some View {
        VStack(alignment: .leading, spacing: 24) {
            HelpPoint(
                number: "1",
                text: "Проверьте имя вашего Flipper.",
                linkLabel: "Как узнать имя Flipper",
                linkURL: .helpToKnowName)

            HelpPoint(
                number: "2",
                text: "Убедитесь, что на Flipper включён Bluetooth.",
                linkLabel: "Как включить Bluetooth на Flipper",
                linkURL: .helpToTurnOnBluetooth)

            HelpPoint(
                number: "3",
                text: "Проверьте Bluetooth на телефоне.",
                linkLabel: "Открыть настройки Bluetooth",
                linkURL: .systemSettings)

            HelpPoint(
                number: "4",
                text: "Отключите Flipper от других приложений и устройств.",
                linkLabel: nil,
                linkURL: nil)

            HelpPoint(
                number: "5",
                text:
                    "Установите последнюю версию прошивки Flipper. " +
                "Регулярно проверяйте обновления.",
                linkLabel: "Установить",
                linkURL: .helpToInstallFirmware)

            HelpPoint(
                number: "6",
                text:
                    "Убедитесь, что на телефоне установлена " +
                "последняя версия приложения Flipper.",
                linkLabel: "Открыть App Store",
                linkURL: .appStore)

            HelpPoint(
                number: "7",
                text: "Попробуйте перезагрузить Flipper.",
                linkLabel: "Как перезагрузить Flipper",
                linkURL: .helpToReboot)
        }
    }
}

struct HelpPoint: View {
    let number: String
    let text: String
    let linkLabel: String?
    let linkURL: URL?

    @Environment(\.openURL) private var openURL

    var body: some View {
        HStack(alignment: .top, spacing: 6) {
            VStack(alignment: .leading) {
                Text("\(number).")
            }
            VStack(alignment: .leading, spacing: 4) {
                Text(text)
                if let linkLabel = linkLabel, let linkURL = linkURL {
                    Button {
                        openURL(linkURL)
                    } label: {
                        Text(linkLabel)
                            .underline()
                    }
                }
            }
        }
        .font(.system(size: 16, weight: .medium))
    }
}
