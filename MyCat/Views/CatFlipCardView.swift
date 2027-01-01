import SwiftUI

struct CatProfileView: View {
    let cat: CatModel

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                Color.clear
                    .aspectRatio(0.81, contentMode: .fit)
                    .overlay { CatImageView(cat: cat) }
                    .clipShape(.rect(cornerRadius: 26))
                Text("Meet \(cat.name)")
                    .font(.largeTitle.bold())
                    .padding(.top, 22)
                Text(cat.id == "milo" ? "Cat of the day" : "Featured cat")
                    .font(.callout.weight(.medium))
                    .foregroundStyle(.secondary)
                    .padding(.top, 8)
                CatFactView(featured: cat.id == "milo")
                    .padding(.top, 28)
            }
            .frame(maxWidth: 520, alignment: .leading)
            .padding(.horizontal, 18)
            .padding(.bottom, 24)
            .frame(maxWidth: .infinity)
        }
        .scrollBounceBehavior(.basedOnSize)
    }
}
