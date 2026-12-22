import Core
import SwiftUI

struct AppSearchView: View {
    @EnvironmentObject var model: Applications
    @Environment(\.dismiss) var dismiss

    @AppStorage(.hiddenApps) var hiddenApps: Set<String> = []

    @Binding var predicate: String
    var predicateIsValid: Bool {
        predicate.count >= 2
    }

    @State private var inProgress: Bool = false
    @State private var applications: [Application] = []
    @State private var error: Applications.Error?

    @StateObject var debouncer = Debouncer(seconds: 1)

    var body: some View {
        VStack(spacing: 0) {
            if model.isOutdatedDevice {
                AppsNotCompatibleFirmware()
                    .padding(.horizontal, 14)
            } else if error != nil {
                AppsAPIError(error: $error, action: reload)
                    .padding(.horizontal, 14)
            } else if !predicateIsValid {
                Placeholder()
            } else if inProgress {
                Spinner()
            } else if applications.isEmpty {
                NothingFound(query: predicate)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .customBackground(.background)
            } else {
                ScrollView {
                    AppList(applications: applications)
                        .padding(14)
                }
                .customBackground(.background)
            }
        }
        .onChange(of: predicate) { newValue in
            search(for: newValue)
        }
    }

    func search(for string: String) {
        Task {
            guard string.count >= 2 else {
                await debouncer.cancel()
                applications = []
                return
            }
            inProgress = true
            await debouncer.submit {
                do {
                    applications = try await model.search(for: string).filter {
                        !self.hiddenApps.contains($0.id)
                    }
                    inProgress = false
                } catch let error as Applications.Error {
                    if error != .canceled {
                        self.error = error
                        inProgress = false
                    }
                } catch {
                    applications = []
                    inProgress = false
                }
            }
        }
    }

    func reload() {
        search(for: predicate)
    }

    struct Placeholder: View {
        var body: some View {
            VStack(spacing: 4) {
                Text("Введите хотя бы два символа,")
                    .font(.system(size: 14, weight: .medium))

                Text("чтобы найти приложение")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(.black40)
            }
        }
    }

    struct NothingFound: View {
        let query: String

        var body: some View {
            VStack(spacing: 4) {
                Text("Ничего не найдено")
                    .font(.system(size: 14, weight: .medium))

                Text("по запросу «\(query)»")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(.black40)
            }
        }
    }
}
