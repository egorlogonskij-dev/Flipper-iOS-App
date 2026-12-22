import Core
import Collections
import SwiftUI

struct DeviceInfoView: View {
    @EnvironmentObject var device: Device
    @Environment(\.dismiss) private var dismiss

    var info: Device.Info { device.info }
    var hardware: Device.Info.Hardware { info.hardware }
    var firmware: Device.Info.Firmware { info.firmware }

    var deviceName: String? { hardware.name }
    var hardwareModel: String? { hardware.model }
    var hardwareRegion: String? { hardware.region.builtin }
    var hardwareRegionProvisioned: String? { hardware.region.provisioned }

    var hardwareVersion: String? { hardware.version }
    var hardwareOTPVersion: String? { info.hardware.otp.version }
    var serialNumber: String? { hardware.uid }

    var softwareRevision: String? { firmware.formatted }
    var buildDate: String? { firmware.build.date }
    var firmwareTarget: String? { firmware.target }
    var protobufVersion: String? { info.protobuf.version.formatted }

    var radioFirmware: String? { info.radio.stack.formatted }

    var otherKeys: OrderedDictionary<String, String?> {
        var result: OrderedDictionary<String, String?> = .init()

        for key in info.unknown.keys.sorted() {
            result[key] = info.unknown[key]
        }

        return result
    }

    var canRefresh: Bool {
        device.status == .connected && device.isInfoReady == true
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 14) {
                DeviceInfoViewCard(
                    title: "Устройство Flipper",
                    values: [
                        "Имя устройства": deviceName,
                        "Модель": hardwareModel,
                        "Регион устройства": hardwareRegion,
                        "Назначенный регион":
                            hardwareRegionProvisioned,
                        "Аппаратная версия": hardwareVersion,
                        "Версия OTP": hardwareOTPVersion,
                        "Серийный номер": serialNumber
                    ]
                )

                DeviceInfoViewCard(
                    title: "Прошивка",
                    values: [
                        "Ревизия ПО": softwareRevision,
                        "Дата сборки": buildDate,
                        "Платформа": firmwareTarget,
                        "Версия Protobuf": protobufVersion
                    ]
                )

                DeviceInfoViewCard(
                    title: "Радиостек",
                    values: [
                        "Прошивка радиомодуля": radioFirmware
                    ]
                )

                DeviceInfoViewCard(
                    title: "Прочее",
                    values: otherKeys
                )
            }
            .textSelection(.enabled)
            .padding(.vertical, 14)
        }
        .background(Color.background)
        .navigationBarBackground(Color.a1)
        .navigationBarBackButtonHidden(true)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            LeadingToolbarItems {
                BackButton {
                    dismiss()
                }
            }
            PrincipalToolbarItems(alignment: .leading) {
                Title("Об устройстве")
            }
            TrailingToolbarItems {
                ShareButton {
                    share()
                }
                .disabled(!device.isInfoReady)
                .opacity(device.isInfoReady ? 1 : 0.4)
            }
        }
        .refreshable(isEnabled: canRefresh) {
            reload()
        }
        .task {
            reload()
        }
    }

    private func reload() {
        Task {
            await device.getInfo()
        }
    }

    private let formatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd-HH-mm-ss"
        return formatter
    }()

    private func share() {
        var array = info.keys.toArray().sorted()

        if let int = device.storageInfo?.internal {
            array.append("storage.int.available: \(int.free)")
            array.append("storage.int.total: \(int.total)")
        }
        if let ext = device.storageInfo?.external {
            array.append("storage.ext.available: \(ext.free)")
            array.append("storage.ext.total: \(ext.total)")
        }

        let name = device.flipper?.name ?? "unknown"
        let content = array.joined(separator: "\n")
        let filename = "dump-\(name)-\(formatter.string(from: Date())).txt"

        shareFile(name: filename, content: content)
    }
}

private extension Dictionary where Key == String, Value == String {
    func toArray() -> [String] {
        self.map { "\($0): \($1)" }
    }
}
