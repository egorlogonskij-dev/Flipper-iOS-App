import SwiftUI

struct PairingIssueAlert: View {
    var isPresented: Binding<Bool>

    @Environment(\.openURL) private var openURL

    var body: some View {
        VStack(spacing: 0) {
            Text("Не удалось подключиться к Flipper")
                .font(.system(size: 16, weight: .bold))
            Text(
                "Сбой сопряжения по Bluetooth. " +
                "Удалите старую пару в настройках iPhone."
            )
            .font(.system(size: 14, weight: .medium))
            .multilineTextAlignment(.center)
            .foregroundColor(.black40)
            .padding(.horizontal, 12)
            .padding(.top, 6)

            VStack(spacing: 24) {
                VStack(spacing: 4) {
                    HStack {
                        Text("1.")
                            .font(.system(size: 14, weight: .bold))
                        Text("Откройте настройки Bluetooth на iPhone")
                            .font(.system(size: 14, weight: .regular))
                        Spacer()
                    }
                    HStack(alignment: .center, spacing: 4) {
                        Image("PairingIssue1_1")
                            .resizable()
                            .frame(width: 40, height: 40)
                        Image("PairingIssue1_2")
                            .resizable()
                            .frame(width: 204, height: 36)
                    }
                    .padding(.horizontal, 10)
                }

                VStack(spacing: 4) {
                    HStack {
                        Text("2.")
                            .font(.system(size: 14, weight: .bold))
                        Text("Выберите свой Flipper")
                            .font(.system(size: 14, weight: .regular))
                        Spacer()
                    }
                    HStack(alignment: .center, spacing: 4) {
                        Image("PairingIssue2")
                            .resizable()
                            .frame(width: 248, height: 33)
                    }
                    .padding(.horizontal, 10)
                }

                VStack(spacing: 4) {
                    HStack {
                        Text("3.")
                            .font(.system(size: 14, weight: .bold))
                        Text("Нажмите «Забыть это устройство»")
                            .font(.system(size: 14, weight: .regular))
                        Spacer()
                    }
                    HStack(alignment: .center, spacing: 4) {
                        Image("PairingIssue3")
                            .resizable()
                            .frame(width: 248, height: 77)
                    }
                    .padding(.horizontal, 10)
                }

                Button {
                    openURL(.systemSettings)
                    isPresented.wrappedValue = false
                } label: {
                    Text("Открыть настройки")
                        .roundedButtonStyle(maxWidth: .infinity)
                }
            }
            .padding(.top, 30)
            .padding(.bottom, 12)
            .padding(.horizontal, 12)
        }
        .frame(width: 292)
        .padding(.top, 9)
    }
}
