import Core
import Notifications

import SwiftUI

struct OptionsView: View {
    @EnvironmentObject var device: Device
    @EnvironmentObject var archive: ArchiveModel
    @Environment(\.dismiss) private var dismiss

    @AppStorage(.isDebugMode) var isDebugMode = false
    @AppStorage(.isSyncingDisabled) var isSyncingDisabled = false
    @AppStorage(.isProvisioningDisabled) var isProvisioningDisabled = false
    @AppStorage(.isDevCatalog) var isDevCatalog = false

    @State private var showRestartTheApp = false

    var isDeviceAvailable: Bool {
        device.status == .connected ||
        device.status == .synchronized
    }

    enum Destination: Hashable {
        case ping
        case stressTest
        case speedTest
        case logs
        case fileManager
        case reportBug
        case infrared
        case overlayTest
    }

    var body: some View {
        List {
            Section(header: Text("Утилиты")) {
                NavigationLink(value: Destination.ping) {
                    Text("Пинг")
                }
                .disabled(!isDeviceAvailable)
                NavigationLink(value: Destination.stressTest) {
                    Text("Нагрузочный тест")
                }
                .disabled(!isDeviceAvailable)
                NavigationLink(value: Destination.speedTest) {
                    Text("Проверка скорости")
                }
                .disabled(!isDeviceAvailable)
                NavigationLink(value: Destination.logs) {
                    Text("Журналы")
                }
                Button("Резервная копия ключей") {
                    Task { share(await archive.backupKeys()) }
                }
                .disabled(archive.items.isEmpty)
            }

            Section(header: Text("Управление")) {
                NavigationLink(value: Destination.fileManager) {
                    Text("Файловый менеджер")
                }
                Button("Перезагрузить Flipper") {
                    device.reboot()
                }
                .foregroundColor(isDeviceAvailable ? .accentColor : .gray)
            }
            .disabled(!isDeviceAvailable)

            Section {
                NotificationsToggle()
            }

            Section {
                HStack {
                    Image("ListForum")
                        .renderingMode(.template)
                    Link(destination: .forum) {
                        Text("Форум")
                            .underline()
                    }
                }
                HStack {
                    Image("ListGitHub")
                        .renderingMode(.template)
                    Link(destination: .github) {
                        Text("GitHub")
                            .underline()
                    }
                }
                HStack {
                    Image("ListBug")
                        .renderingMode(.template)
                    NavigationLink(value: Destination.reportBug) {
                        Text("Сообщить об ошибке")
                    }
                }
            }
            .foregroundColor(.primary)

            if isDebugMode {
                Section(header: Text("Отладка")) {
                    Toggle(isOn: $isSyncingDisabled) {
                        Text("Отключить автосинхронизацию")
                    }
                    .tint(.a1)
                    Toggle(isOn: $isProvisioningDisabled) {
                        Text("Отключить настройку региона")
                    }
                    .tint(.a1)
                    Toggle(isOn: $isDevCatalog) {
                        Text("Тестовый каталог")
                    }
                    .tint(.a1)

                    #if DEBUG
                    NavigationLink(value: Destination.overlayTest) {
                        Text("Проверка всплывающих окон")
                    }
                    NavigationLink(value: Destination.infrared) {
                        Text("Раскладки ИК-пультов")
                    }
                    #endif
                }

                Section {
                    ResetButton()
                }
            }

            Section {
            } footer: {
                Version(isDebugMode: $isDebugMode)
            }
            .padding(.top, -40)
            .padding(.bottom, 20)
        }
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
                Title("Настройки")
            }
        }
        .onChange(of: isDevCatalog) { _ in
            showRestartTheApp = true
        }
        .alert(isPresented: $showRestartTheApp) {
            RestartTheAppAlert(isPresented: $showRestartTheApp)
        }
        .navigationDestination(for: Destination.self) { destination in
            switch destination {
            case .ping: PingView()
            case .stressTest: StressTestView()
            case .speedTest: SpeedTestView()
            case .logs: LogsView()
            case .fileManager: FileManagerView()
            case .reportBug: ReportBugView()
            case .infrared: InfraredDebugLayout()
            case .overlayTest: OverlayTestView()
            }
        }
    }
}

extension OptionsView {
    struct NotificationsToggle: View {
        @EnvironmentObject var notifications: Notifications
        @Environment(\.notifications) var inApp

        @AppStorage(.isNotificationsOn) var isNotificationsOn = false

        // @State var showSpinner: Bool = false

        var body: some View {
            Toggle(isOn: $isNotificationsOn) {
                VStack(alignment: .leading) {
                    Text("Уведомления")
                    Text("Сообщать о новых версиях прошивки")
                        .font(.system(size: 12))
                        .foregroundColor(.black40)
                }
            }
            .tint(.a1)
            .onChange(of: isNotificationsOn) { newValue in
                enableNotifications(newValue)
            }
            .task {
                await reloadPermissions()
            }
        }

        func reloadPermissions() async {
            let isEnabled = await notifications.isEnabled
            if isEnabled != isNotificationsOn {
                isNotificationsOn = isEnabled
            }
        }

        func enableNotifications(_ newValue: Bool) async {
            do {
                if newValue {
                    try await notifications.enable()
                    inApp.notifications.showEnabled = true
                } else {
                    await notifications.disable()
                }
            } catch {
                isNotificationsOn = false
                inApp.notifications.showDisabled = true
            }
        }

        func enableNotifications(_ newValue: Bool) {
            Task { await enableNotifications(newValue) }
        }
    }

    struct ResetButton: View {
        @State private var showResetApp = false

        var body: some View {
            Button("Сбросить приложение") {
                showResetApp = true
            }
            .foregroundColor(.sRed)
            .confirmationDialog("", isPresented: $showResetApp) {
                Button("Сбросить приложение", role: .destructive) {
                    Task { await AppReset.reset() }
                }
            }
        }
    }

    struct Version: View {
        @Binding var isDebugMode: Bool

        @State private var versionTapCount = 0

        var appVersion: String {
            Bundle.releaseVersion
        }

        var body: some View {
            VStack(alignment: .center) {
                Text("Приложение Flipper")
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(.black20)
                Text("Версия \(appVersion)")
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(.black40)
            }
            .padding(.vertical, 20)
            .frame(maxWidth: .infinity)
            .onTapGesture {
                onVersionTapGesture()
            }
        }

        func onVersionTapGesture() {
            versionTapCount += 1
            if versionTapCount == 10 {
                isDebugMode = true
                versionTapCount = 0
            }
        }
    }
}
