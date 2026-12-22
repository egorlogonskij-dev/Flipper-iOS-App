import Core
import Catalog

import SwiftUI

struct HubView: View {
    @State private var path = NavigationPath()

    enum Destination: Hashable {
        case infrared
    }

    var body: some View {
        NavigationStack(path: $path) {
            ScrollView {
                VStack(spacing: 14) {
                    InfraredLibraryCardButton {
                        path.append(Destination.infrared)
                    }
                }
                .padding(14)
            }
            .background(Color.background)
            .navigationBarBackground(Color.a1)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                LeadingToolbarItems {
                    Title("Инструменты")
                        .padding(.leading, 8)
                }
            }
            .navigationDestination(for: Destination.self) { destination in
                switch destination {
                case .infrared: InfraredView()
                }
            }
        }
        .environment(\.path, $path)
    }
}
