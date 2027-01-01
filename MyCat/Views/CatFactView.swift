import SwiftUI

struct CatFactView: View {
    let featured: Bool
    @State private var fact: String?

    var body: some View {
        Text(fact ?? "A cat’s whiskers help it sense what’s nearby, even in the dark.")
            .font(.title2.weight(.medium))
            .lineSpacing(3)
            .task {
                guard !featured, fact == nil else { return }
                fact = try? await fetchCatFact().fact
            }
    }
}
