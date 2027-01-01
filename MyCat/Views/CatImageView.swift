import SwiftUI

struct CatImageView: View {
    let cat: CatModel

    var body: some View {
        GeometryReader { proxy in
            Group {
                if cat.id == "milo" {
                    Image("Milo").resizable().scaledToFill()
                } else {
                    AsyncImage(url: URL(string: cat.url)) { phase in
                        switch phase {
                        case .success(let image):
                            image.resizable().scaledToFill()
                        case .failure:
                            Text("Photo unavailable").foregroundStyle(.secondary)
                        default:
                            ProgressView()
                        }
                    }
                }
            }
            .frame(width: proxy.size.width, height: proxy.size.height)
            .background(.orange.opacity(0.08))
            .clipped()
        }
    }
}
