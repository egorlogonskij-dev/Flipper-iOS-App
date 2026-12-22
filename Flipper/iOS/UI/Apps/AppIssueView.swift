import Core
import SwiftUI

struct AppIssueView: View {
    let application: Application

    @Environment(\.openURL) var openURL
    @Environment(\.dismiss) var dismiss

    var instruction: AttributedString {
        var text: AttributedString = """
            1. В репозитории приложения откройте Issues.
            2. Нажмите New issue и опишите ошибку.
            Укажите, как её повторить. Это поможет разработчику \
            быстрее найти и исправить ошибку.
            """

        text.font = .system(size: 14)

        if let range = text.range(of: "Issues") {
            text[range].font = .system(size: 14, weight: .bold)
        }

        if let range = text.range(of: "New issue") {
            text[range].font = .system(size: 14, weight: .bold)
        }

        return text
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                Text(
                    "Опишите ошибку на GitHub или " +
                    "свяжитесь с разработчиком"
                )
                .font(.system(size: 16))

                Image("GitHubIssueContent")
                    .resizable()
                    .scaledToFit()
                    .background(
                        Image("GitHubIssueBackground")
                            .resizable()
                            .scaledToFit()
                    )

                Text(instruction)

                UnderlinedURL(
                    image: "GitHub",
                    label: "Открыть репозиторий",
                    url: application.current.links.github
                )
            }
            .padding(.vertical, 24)
            .padding(.horizontal, 14)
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
                Title("Сообщить об ошибке")
            }
        }
    }
}
