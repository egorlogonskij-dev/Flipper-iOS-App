import SwiftUI

extension ReportBugView {
    struct SuccessView: View {
        @Environment(\.colorScheme) private var colorScheme

        @State var showCopied = false

        let id: String

        var placeholderColor: Color {
            switch colorScheme {
            case .light: return .black16
            default: return .black60
            }
        }

        var text: AttributedString = {
            var source: AttributedString = """
                Чтобы мы быстрее исправили ошибку, опишите её на форуме. \
                Как это сделать.

                Проверьте версию из TestFlight. Если ошибка не повторяется, \
                мы уже её исправили.
                """

            source.foregroundColor = .black40

            guard let range = source.range(
                of: "Как это сделать."
            ) else {
                return source
            }

            source[range].foregroundColor = .a2
            source[range].link = .bugReport
            source[range].underlineStyle = .single

            return source
        }()

        var issueID: some View {
            VStack(alignment: .leading, spacing: 4) {
                Text("Номер обращения:")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(.black40)

                HStack {
                    Text(id)
                        .lineLimit(1)

                    Spacer()

                    Button {
                        copyId()
                    } label: {
                        Text(showCopied ? "Скопировано" : "Копировать")
                            .foregroundColor(showCopied ? .black40 : .a2)
                    }
                    .disabled(showCopied)
                }
                .font(.system(size: 14, weight: .medium))
                .padding(12)
                .overlay {
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(placeholderColor, lineWidth: 1)
                }
            }
        }

        var body: some View {
            VStack(spacing: 0) {
                VStack(spacing: 12) {
                    Text("Отчёт отправлен")
                        .font(.system(size: 18, weight: .bold))

                    Image("ReportSuccessful")
                        .font(.system(size: 14, weight: .medium))
                }
                .padding(.top, 18)

                VStack(spacing: 18) {
                    issueID

                    Text(text)
                }
                .padding(.top, 32)

                Spacer()
            }
            .padding(.top, 14)
            .padding(.horizontal, 14)
        }

        func copyId() {
            UIPasteboard.general.string = id
            Task { @MainActor in
                showCopied = true
                try await Task.sleep(seconds: 3)
                withAnimation {
                    showCopied = false
                }
            }
        }
    }
}
