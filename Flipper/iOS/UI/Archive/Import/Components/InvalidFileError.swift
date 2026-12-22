import SwiftUI

extension ImportView {
    struct InvalidFileError: View {
        var body: some View {
            VStack(spacing: 8) {
                Image("SharingInvalidFile")
                    .resizable()
                    .frame(width: 115, height: 86)

                VStack(spacing: 4) {
                    Text("Неверный формат файла")
                        .font(.system(size: 14, weight: .medium))
                    Text("Не удалось импортировать файл")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.black30)
                }
            }
        }
    }
}
