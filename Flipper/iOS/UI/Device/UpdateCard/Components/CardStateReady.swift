import Core
import SwiftUI

extension DeviceUpdateCard {
    struct CardStateReady: View {
        @EnvironmentObject var updateModel: UpdateModel
        @State private var showFileImporter = false
        @State private var pickedFile: URL?
        @State private var showWrongType = false

        let state: UpdateModel.State.Ready
        let startUpdate: () -> Void

        var version: Update.Version? {
            updateModel.available
        }

        var updateChannel: Update.Channel {
            get { updateModel.updateChannel }
            nonmutating set { updateModel.updateChannel = newValue }
        }

        var description: String {
            switch state {
            case .noUpdates:
                return "В выбранном канале нет обновлений"
            case .versionUpdate:
                return "Обновите Flipper до последней версии"
            case .channelUpdate:
                return "Текущая прошивка не соответствует каналу. " +
                    "Будет установлена выбранная версия."
            }
        }

        var body: some View {
            VStack(spacing: 0) {
                HStack {
                    UpdateChannelLabel()

                    Spacer()

                    if let version = version {
                        SelectChannel(version: version) {
                            updateChannel = $0
                        }
                    }
                }
                .font(.system(size: 14))
                .padding(.horizontal, 12)
                .padding(.top, 4)

                Divider()

                if updateChannel == .custom {
                    ChooseFileButton {
                        pickedFile = nil
                        showFileImporter = true
                    }

                    VStack {
                        Text(
                            "Коснитесь архива обновления .tgz один раз"
                        )
                        .font(.system(size: 12, weight: .medium))
                        .multilineTextAlignment(.center)
                        .foregroundColor(.black16)
                    }
                    .padding(.top, 5)
                    .padding(.bottom, 8)
                    .padding(.horizontal, 12)
                } else {
                    UpdateButton(state: state) {
                        startUpdate()
                    }

                    VStack {
                        Text(description)
                            .font(.system(size: 12, weight: .medium))
                            .multilineTextAlignment(.center)
                            .foregroundColor(.black16)
                    }
                    .padding(.top, 5)
                    .padding(.bottom, 8)
                    .padding(.horizontal, 12)
                }
            }
            .sheet(
                isPresented: $showFileImporter,
                onDismiss: finishPicking
            ) {
                FirmwarePicker { url in
                    pickedFile = url
                    showFileImporter = false
                }
            }
            .alert("Нужен файл .tgz", isPresented: $showWrongType) {
                Button("Закрыть", role: .cancel) {}
            } message: {
                Text("Выберите архив обновления для Flipper Zero. " +
                    "Распаковывать или переименовывать его не нужно.")
            }
            .onOpenURL { url in
                detectCustomUpdateURL(url)
            }
        }

        func finishPicking() {
            guard let url = pickedFile else { return }
            pickedFile = nil
            guard FirmwareFile.accepts(url) else {
                showWrongType = true
                return
            }
            customUpdateFileChosen(url)
        }

        func detectCustomUpdateURL(_ url: URL) {
            if FirmwareFile.accepts(url) {
                customUpdateFileChosen(url)
            } else if url.host == "lab.flipper.net" {
                customUpdateURLChosen(url)
            }
        }

        func customUpdateFileChosen(_ url: URL) {
            if let firmware = Update.Firmware(decodingFileURL: url) {
                updateChannel = .custom
                updateModel.customFirmware = firmware
                startUpdate()
            }
        }

        func customUpdateURLChosen(_ url: URL) {
            if let firmware = Update.Firmware(decodingWebURL: url) {
                updateChannel = .custom
                updateModel.customFirmware = firmware
                startUpdate()
            }
        }
    }
}

private extension Update.Firmware {
    init?(decodingFileURL url: URL) {
        self.init(
            version: .init(
                name: url.lastPathComponent,
                channel: .custom),
            changelog: "",
            url: url
        )
    }

    init?(decodingWebURL url: URL) {
        let components = URLComponents(
            url: url,
            resolvingAgainstBaseURL: false
        )

        guard
            let queryItems = components?.queryItems,
            let link = queryItems.firstValue(forKey: "url"),
            let updateUrl = URL(string: link),
            let channel = queryItems.firstValue(forKey: "channel"),
            let version = queryItems.firstValue(forKey: "version")
        else { return nil }

        self.init(
            version: .init(name: "\(channel) \(version)", channel: .custom),
            changelog: "",
            url: updateUrl
        )
    }
}

private extension Array where Element == URLQueryItem {
    func firstValue(forKey key: String) -> String? {
        first { $0.name == key }?.value
    }
}
