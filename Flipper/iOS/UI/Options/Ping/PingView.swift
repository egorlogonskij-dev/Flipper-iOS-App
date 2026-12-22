import Core
import SwiftUI

struct PingView: View {
    // next step
    @StateObject var pingTest = Dependencies.shared.pingTest
    @Environment(\.dismiss) private var dismiss
    @State private var entered: String = ""

    var body: some View {
        VStack(spacing: 20) {
            HStack {
                Text("Время запроса: \(pingTest.requestTimestamp)")
                Spacer()
            }

            HStack {
                Text("Время ответа: \(pingTest.responseTimestamp)")
                Spacer()
            }

            HStack {
                Text("Время: \(pingTest.time) мс")
                Spacer()
            }

            HStack {
                Text("Скорость: \(pingTest.bytesPerSecond) Б/с")
                Spacer()
            }

            HStack {
                Text("Объём данных: \(Int(pingTest.payloadSize))")
                Spacer()
            }

            Slider(
                value: $pingTest.payloadSize,
                in: (0...1024),
                step: 1
            ) {
                Text("Размер пакета")
            } minimumValueLabel: {
                Text("1")
            } maximumValueLabel: {
                Text(String(1024))
            }
            .padding(.vertical, 30)

            Button("Отправить пинг") {
                pingTest.sendPing()
            }
        }
        .padding(14)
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
                Title("Пинг")
            }
        }
    }
}
