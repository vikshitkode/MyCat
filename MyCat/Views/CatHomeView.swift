import SwiftUI

struct CatHomeView: View {
    @Environment(\.colorScheme) private var scheme
    @State private var cats = [CatModel(id: "milo", url: "", width: 1200, height: 1680)]
    @State private var selection = "milo"
    @State private var showAbout = false
    @State private var showFavorites = false
    @AppStorage("favoriteCats") private var saved = Data()

    private var favorites: [CatModel] {
        (try? JSONDecoder().decode([CatModel].self, from: saved)) ?? []
    }

    private var current: CatModel {
        cats.first { $0.id == selection } ?? cats[0]
    }

    var body: some View {
        VStack(spacing: 20) {
            HStack {
                Button("MyCatzy") { showAbout = true }
                    .font(.largeTitle.bold())
                    .buttonStyle(.plain)
                    .accessibilityLabel("About MyCatzy")
                Spacer()
                Button("Favorites", systemImage: "heart.fill") { showFavorites = true }
                    .labelStyle(.iconOnly)
                    .font(.headline)
                    .foregroundStyle(Color(red: 0.98, green: 0.46, blue: 0.22))
                    .frame(width: 44, height: 44)
                    .background(.orange.opacity(0.16), in: Circle().inset(by: 2))
            }
            .padding(.horizontal, 18)
            .padding(.top, 12)
            .frame(maxWidth: 556)

            TabView(selection: $selection) {
                ForEach(cats) { cat in
                    CatProfileView(cat: cat).tag(cat.id)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
        }
        .foregroundStyle(scheme == .dark ? Color.white : Color(red: 0.07, green: 0.07, blue: 0.095))
        .background((scheme == .dark ? Color(white: 0.09) : Color(red: 1, green: 0.975, blue: 0.952)).ignoresSafeArea())
        .sheet(isPresented: $showAbout) {
            CatAboutView().presentationDetents([.medium, .large])
        }
        .sheet(isPresented: $showFavorites) {
            NavigationStack {
                List {
                    let isSaved = favorites.contains { $0.id == selection }
                    Button(isSaved ? "Remove \(current.name) from Favorites" : "Add \(current.name) to Favorites",
                           systemImage: isSaved ? "heart.fill" : "heart") {
                        let updated = isSaved ? favorites.filter { $0.id != selection } : [current] + favorites
                        if let data = try? JSONEncoder().encode(updated) { saved = data }
                    }
                    ForEach(favorites) { cat in
                        NavigationLink {
                            CatProfileView(cat: cat)
                        } label: {
                            HStack {
                                CatImageView(cat: cat)
                                    .frame(width: 60, height: 60)
                                    .clipShape(.rect(cornerRadius: 10))
                                Text(cat.name)
                            }
                        }
                    }
                    .onDelete { offsets in
                        var updated = favorites
                        updated.remove(atOffsets: offsets)
                        if let data = try? JSONEncoder().encode(updated) { saved = data }
                    }
                }
                .navigationTitle("Favorites")
                .toolbar {
                    Button("Done") { showFavorites = false }
                }
            }
        }
        .task {
            guard cats.count == 1, let results = try? await fetchCats() else { return }
            var ids = Set(cats.map(\.id))
            cats += results.filter { ids.insert($0.id).inserted }
        }
    }
}

extension CatModel {
    var name: String {
        if id == "milo" { return "Milo" }
        let names = ["Luna", "Leo", "Poppy", "Oliver", "Nala", "Cleo", "Jasper", "Mocha", "Biscuit", "Pepper"]
        return names[id.utf8.reduce(0) { $0 + Int($1) } % names.count]
    }
}

#Preview { CatHomeView() }
