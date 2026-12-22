import SwiftUI

extension ReportBugView {
    struct SubmitView: View {
        var body: some View {
            ZStack {
                VStack(spacing: 14) {
                    Spinner()

                    Text("Отправка отчёта…")
                        .font(.system(size: 17, weight: .medium))
                        .foregroundColor(.black60)
                }
            }
        }
    }
}
