import SwiftUI

struct OverlayTestView: View {
    @Environment(\.dismiss) private var dismiss

    @State private var showAlert = false
    @State private var showNotification = false
    @State private var showPopup = false

    @State private var tapCount = 0

    var body: some View {
        List {
            Section {
                Button {
                    tapCount += 1
                } label: {
                    HStack {
                        Text("Счётчик нажатий")
                        Spacer()
                        Text("\(tapCount)")
                            .foregroundColor(.black40)
                    }
                }
            } header: {
                Text("Проверка нажатий")
            } footer: {
                Text(
                    "Когда виден баннер, кнопка должна " +
                    "работать, а нажатия на сам баннер " +
                    "не должны передаваться экрану под ним. " +
                    "При появлении диалога или всплывающего окна " +
                    "весь экран должен блокироваться."
                )
            }

            Section(header: Text("Всплывающие окна")) {
                Button("Показать диалог") {
                    showAlert = true
                }
                Button("Показать уведомление") {
                    showNotification = true
                }
                Button("Открыть всплывающее окно") {
                    showPopup = true
                }
                Button("Уведомление, затем диалог") {
                    showNotification = true
                    showAlert = true
                }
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
                Title("Проверка всплывающих окон")
            }
        }
        .alert(isPresented: $showAlert) {
            OverlayTestAlert(isPresented: $showAlert)
        }
        .notification(isPresented: $showNotification) {
            Banner(
                image: "Done",
                title: "Тестовое уведомление",
                description: "Нажатия вокруг баннера должны проходить"
            )
        }
        .popup(isPresented: $showPopup) {
            OverlayTestPopup()
                .frame(maxWidth: .infinity)
                .padding(.top, 120)
        }
    }
}

extension OverlayTestView {
    struct OverlayTestAlert: View {
        @Binding var isPresented: Bool

        var body: some View {
            VStack(spacing: 24) {
                VStack(spacing: 4) {
                    Text("Тестовый диалог")
                        .font(.system(size: 14, weight: .bold))

                    Text(
                        "Нажатия на затемнённый фон не должны " +
                        "передаваться экрану под этим диалогом."
                    )
                    .font(.system(size: 14, weight: .medium))
                    .multilineTextAlignment(.center)
                    .foregroundColor(.black40)
                    .padding(.horizontal, 12)
                }
                .padding(.top, 25)

                AlertButtons(
                    isPresented: $isPresented,
                    text: "Понятно",
                    cancel: "Отмена"
                ) {
                }
            }
        }
    }

    struct OverlayTestPopup: View {
        var body: some View {
            HStack {
                Spacer()
                Card {
                    VStack(spacing: 4) {
                        Text("Тестовое окно")
                            .font(.system(size: 14, weight: .bold))

                        Text("Нажмите за пределами окна, чтобы закрыть его")
                            .font(.system(size: 12, weight: .medium))
                            .foregroundColor(.black40)
                    }
                    .padding(12)
                }
                Spacer()
            }
        }
    }
}
