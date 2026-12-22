import SwiftUI

extension NFCEditorView {
    struct SaveChangesAlert: View {
        @Binding var isPresented: Bool
        let save: () -> Void
        let saveAs: () -> Void
        let dontSave: () -> Void

        var body: some View {
            VStack(spacing: 24) {
                VStack(spacing: 4) {
                    Text("Сохранить изменения?")
                        .font(.system(size: 14, weight: .bold))
                        .padding(.top, 5)

                    Text("Несохранённые изменения будут потеряны")
                        .font(.system(size: 14, weight: .medium))
                        .multilineTextAlignment(.center)
                        .foregroundColor(.black40)
                        .padding(.horizontal, 12)
                }

                VStack(spacing: 14) {
                    Divider()
                    Button {
                        isPresented = false
                        save()
                    } label: {
                        Text("Сохранить")
                            .font(.system(size: 14, weight: .bold))
                            .foregroundColor(.a2)
                    }

                    Divider()
                    Button {
                        isPresented = false
                        dontSave()
                    } label: {
                        Text("Не сохранять")
                            .font(.system(size: 14, weight: .bold))
                            .foregroundColor(.primary)
                    }

                    Divider()
                    Button {
                        isPresented = false
                        saveAs()
                    } label: {
                        Text("Сохранить дамп как…")
                            .font(.system(size: 14, weight: .bold))
                            .foregroundColor(.primary)
                    }
                }
            }
        }
    }
}
