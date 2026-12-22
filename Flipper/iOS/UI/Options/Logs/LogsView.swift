import Core

import Logging
import SwiftUI

struct LogsView: View {
    // next step
    @StateObject var logs: Logs = .init(
        loggerStorage: Dependencies.shared.loggerStorage
    )
    @Environment(\.dismiss) private var dismiss

    @AppStorage(.logLevelKey) var logLevel: Logger.Level = .debug

    public var logLevels: [Logger.Level] {
        Logger.Level.allCases
    }

    var body: some View {
        List {
            ForEach(logs.records, id: \.self) { name in
                NavigationLink(name) {
                    LogView(name: name)
                        .environmentObject(logs)
                }
            }
            .onDelete { indexSet in
                Task { await logs.delete(indexSet) }
            }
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
                Title("Журналы")
            }
            TrailingToolbarItems {
                NavBarMenu {
                    ForEach(logLevels, id: \.self) { level in
                        Button {
                            logLevel = level
                        } label: {
                            HStack {
                                Text(level.displayTitle)
                                if level == logLevel {
                                    Image(systemName: "checkmark")
                                }
                            }
                        }
                    }
                } label: {
                    Text("Уровень журнала")
                        .font(.system(size: 14, weight: .bold))
                        .padding(.horizontal, 4)
                }

                NavBarButton {
                    Task { await logs.deleteAll() }
                } label: {
                    Text("Удалить все")
                        .font(.system(size: 14, weight: .bold))
                        .padding(.horizontal, 4)
                }
                .padding(.trailing, 4)
            }
        }
        .task {
            logs.reload()
        }
    }
}

private extension Logger.Level {
    var displayTitle: String {
        switch self {
        case .trace: return "Трассировка"
        case .debug: return "Отладка"
        case .info: return "Информация"
        case .notice: return "Уведомления"
        case .warning: return "Предупреждения"
        case .error: return "Ошибки"
        case .critical: return "Критические ошибки"
        }
    }
}
