import SwiftData
import SwiftUI

struct ContentView: View {
    @Environment(\.modelContext) var modelContext

    @Query var beans: [CoffeeBean]

    @State private var path = NavigationPath()
    @State private var isChoosingFile = false

    var sortedBeans: [CoffeeBean] {
        beans.sorted(by: >)
    }

    var beanData: Data {
        do {
            let encoder = JSONEncoder()
            encoder.outputFormatting = .prettyPrinted
            return try encoder.encode(beans)
        } catch {
            fatalError(error.localizedDescription)
        }
    }

    var body: some View {
        NavigationStack(path: $path) {
            Group {
                if beans.isEmpty {
                    ContentUnavailableView(
                        "No Coffee Beans",
                        systemImage: "cup.and.saucer",
                        description: Text("Tap the \(Image(systemName: "plus")) to add one and start pulling shots")
                    )
                } else {
                    List {
                        ForEach(sortedBeans) { bean in
                            NavigationLink(value: bean) {
                                HStack {
                                    RoastLevelIcon(roastLevel: bean.roastLevel)
                                        .frame(width: 30)
                                        .padding(.trailing, 8)
                                    VStack(alignment: .leading) {
                                        Text(bean.name)
                                            .font(.headline)
                                        if let lastShotDate = bean.lastShotDateFormatted {
                                            Text("Last pulled \(lastShotDate)")
                                                .font(.subheadline)
                                                .foregroundStyle(.secondary)
                                        }
                                    }
                                }
                            }
                        }
                        .onDelete(perform: deleteCoffeeBeans)
                    }
                }
            }
            .navigationTitle("The Daily Grind")
            .navigationDestination(for: CoffeeBean.self) {
                EditCoffeeBeanView(bean: $0, path: $path)
            }
            .toolbar {
                ShareLink(item: beanData, preview: SharePreview("Espresso Data"))
                Button("Import", systemImage: "square.and.arrow.down") {
                    isChoosingFile = true
                }
                Button("Add bean", systemImage: "plus", action: addCoffeeBean)
            }
            .fileImporter(isPresented: $isChoosingFile, allowedContentTypes: [.json]) { result in
                do {
                    let url = try result.get()
                    try importShots(from: url)
                } catch {
                    print("Failed to import espresso data: \(error.localizedDescription)")
                }
            }
        }
    }

    func addCoffeeBean() {
        let bean = CoffeeBean(name: "", roastLevel: "Dark")
        modelContext.insert(bean)
        path.append(bean)
    }

    func deleteCoffeeBeans(at offsets: IndexSet) {
        let beansToDelete = offsets.map { sortedBeans[$0] }
        for bean in beansToDelete {
            modelContext.delete(bean)
        }
    }

    func importShots(from url: URL) throws {
        guard url.startAccessingSecurityScopedResource() else {
            print("Unable to access file")
            return
        }
        defer { url.stopAccessingSecurityScopedResource() }

        let data = try Data(contentsOf: url)
        let newBeans = try JSONDecoder().decode([CoffeeBean].self, from: data)
        for bean in newBeans {
            modelContext.insert(bean)
        }
    }
}

#Preview {
    ContentView()
}
