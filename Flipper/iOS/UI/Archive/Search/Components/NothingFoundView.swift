import SwiftUI

struct NothingFoundView: View {
    var body: some View {
        VStack(spacing: 12) {
            Image("NothingFound")

            Text("Ничего не найдено")
                .font(.system(size: 16, weight: .bold))

            Text("Нет файлов с таким именем\nили заметкой")
                .font(.system(size: 14, weight: .medium))
                .multilineTextAlignment(.center)
                .foregroundColor(.black40)
        }
    }
}
