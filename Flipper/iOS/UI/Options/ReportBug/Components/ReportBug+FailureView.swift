import SwiftUI

extension ReportBugView {
    struct FailureView: View {
        @Environment(\.colorScheme) private var colorScheme

        var placeholderColor: Color {
            switch colorScheme {
            case .light: return .black16
            default: return .black60
            }
        }

        var text: AttributedString = {
            var source: AttributedString = """
                Не удалось отправить отчёт. Повторите попытку позже или \
                опишите ошибку на форуме. Как это сделать.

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

        var body: some View {
            VStack(spacing: 0) {
                VStack(spacing: 12) {
                    Text("Не удалось отправить отчёт")
                        .font(.system(size: 18, weight: .bold))

                    Image("ReportFailed")
                        .font(.system(size: 14, weight: .medium))
                }
                .padding(.top, 18)

                VStack(spacing: 18) {
                    Text(text)
                }
                .padding(.top, 32)

                Spacer()
            }
            .padding(.top, 14)
            .padding(.horizontal, 14)
        }
    }
}
