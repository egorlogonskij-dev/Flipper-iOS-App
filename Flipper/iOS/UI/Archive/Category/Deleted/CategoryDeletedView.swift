import Core
import SwiftUI

extension ArchiveView {
    struct CategoryDeletedView: View {
        @EnvironmentObject var archive: ArchiveModel
        @Environment(\.path) private var path
        @Environment(\.dismiss) private var dismiss

        @State private var showRestoreSheet = false
        @State private var showDeleteSheet = false

        var restoreSheetTitle: String {
            "Удалённые ключи будут восстановлены и синхронизированы с Flipper"
        }

        var deleteSheetTitle: String {
            "Все эти ключи будут удалены.\nОтменить действие нельзя."
        }

        var toolbarActionsColor: Color {
            archive.deleted.isEmpty ? .primary.opacity(0.5) : .primary
        }

        var body: some View {
            ZStack {
                Text("Нет удалённых ключей")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.black40)
                    .opacity(archive.deleted.isEmpty ? 1 : 0)

                ScrollView {
                    CategoryList(items: archive.deleted) { item in
                        path.append(Destination.infoDeleted(item))
                    }
                    .padding(14)
                }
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
                    Title("Удалённые")
                }
                TrailingToolbarItems {
                    HStack(spacing: 8) {
                        NavBarButton {
                            showRestoreSheet = true
                        } label: {
                            Text("Восстановить все")
                                .font(.system(size: 12, weight: .bold))
                                .foregroundColor(toolbarActionsColor)
                        }
                        .confirmationDialog(
                            restoreSheetTitle,
                            isPresented: $showRestoreSheet,
                            titleVisibility: .visible
                        ) {
                            Button("Восстановить все") {
                                archive.restoreAll()
                            }
                        }

                        NavBarButton {
                            showDeleteSheet = true
                        } label: {
                            Text("Удалить все")
                                .font(.system(size: 12, weight: .bold))
                                .foregroundColor(toolbarActionsColor)
                        }
                        .confirmationDialog(
                            deleteSheetTitle,
                            isPresented: $showDeleteSheet,
                            titleVisibility: .visible
                        ) {
                            Button("Удалить все", role: .destructive) {
                                archive.deleteAll()
                            }
                        }
                    }
                    .disabled(archive.deleted.isEmpty)
                }
            }
        }
    }
}
