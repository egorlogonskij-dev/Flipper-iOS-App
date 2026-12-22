import SwiftUI

struct InstructionView: View {
    var body: some View {
        VStack(spacing: 0) {
            Text(
                """
                Включите Bluetooth
                на Flipper
                """)
                .font(.system(size: 24, weight: .bold))
                .multilineTextAlignment(.center)
                .padding(.top, 48)

            Spacer()

            VStack(spacing: 8) {
                Image("BluetoothSettings")
                    .resizable()
                    .scaledToFit()

                Image("Breadcrumbs")
            }

            Spacer()

            NavigationLink {
                ConnectionView()
                    .customBackground(Color.background)
            } label: {
                Text("Подключить")
                    .font(.system(size: 16, weight: .bold))
                    .roundedButtonStyle(height: 51, maxWidth: .infinity)
            }
            .padding(.horizontal, 18)

            VStack(spacing: 8) {
                Text("Нажимая «Подключить», вы принимаете")
                    .foregroundColor(.black30)

                VStack(spacing: 3) {
                    Button {
                        openTermsOfService()
                    } label: {
                        Text("Условия использования")
                            .underline()
                    }

                    Text("и")
                        .foregroundColor(.black30)

                    Button {
                        openPrivacyPolicy()
                    } label: {
                        Text("Политику конфиденциальности")
                            .underline()
                    }
                }
                .font(.system(size: 14, weight: .medium))
            }
            .multilineTextAlignment(.center)
            .padding(.horizontal, 14)
            .padding(.top, 12)
            .padding(.bottom, 12)
        }
    }

    func openTermsOfService() {
        UIApplication.shared.open(.termsOfServiceURL)
    }

    func openPrivacyPolicy() {
        UIApplication.shared.open(.privacyPolicyURL)
    }
}
