import Charts
import SwiftData
import SwiftUI

struct EditCoffeeBeanView: View {
    @Bindable var bean: CoffeeBean
    @Binding var path: NavigationPath

    @Environment(\.modelContext) var modelContext

    @State private var newShot: EspressoShot?
    @State private var newShotRecipe: Recipe?

    let roastLevels = ["Dark", "Medium", "Light"]

    // TODO: move to AppSettings?
    let minInsightOccurrence = 2

    var shotsByRecipe: [(Recipe, [EspressoShot])] {
        Dictionary(grouping: bean.shots, by: { $0.recipe })
            .filter { $0.value.count >= minInsightOccurrence }
            .sorted { $0.0 < $1.0 } // by recipe
    }

    var body: some View {
        Form {
            Section {
                TextField("Name or Origin", text: $bean.name)
                    .textInputAutocapitalization(.words)
                TextField("Roaster or Distributor", text: $bean.roaster)
                    .textInputAutocapitalization(.words)
                Picker("Roast Level", selection: $bean.roastLevel) {
                    ForEach(roastLevels, id: \.self) {
                        Text($0)
                    }
                }
            }

            if shotsByRecipe.isEmpty == false {
                Section("Average Ratios") {
                    Chart {
                        RuleMark(x: .value("Upper Limit", 2.2))
                            .foregroundStyle(.red.opacity(0.5))
                        RuleMark(x: .value("Lower Limit", 1.8))
                            .foregroundStyle(.red.opacity(0.5))
                        ForEach(shotsByRecipe, id: \.0) { recipe, shots in
                            let average = shots.average(\.ratio)
                            let standardDeviation = shots.standardDeviation(\.ratio)
                            BarMark(
                                x: .value("Average Ratio", average),
                                y: .value("Recipe", recipe.formatted())
                            )
                            .annotation(position: .overlay, alignment: .leading) {
                                Text("\(average, specifier: "%.2f") (\(shots.count) shots, σ = \(standardDeviation, specifier: "%.2f"))")
                                    .font(.caption)
                                    .padding(.leading)
                            }
                        }
                    }
                    .frame(minHeight: CGFloat(shotsByRecipe.count) * 50)
                    .padding(.vertical)
                }
            }

            if bean.shots.isEmpty == false {
                Section("History") {
                    ForEach(bean.sortedShots) { shot in
                        NavigationLink(value: shot) {
                            EspressoShotSummaryView(shot: shot)
                        }
                    }
                    .onDelete(perform: deleteShots)
                }
            }
        }
        .navigationTitle("Coffee Bean")
        .navigationBarTitleDisplayMode(.inline)
        .navigationDestination(for: EspressoShot.self) {
            EditEspressoShotView(shot: $0)
        }
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button("Pull a Shot", systemImage: "cup.and.heat.waves", action: prepareShot)
            }
        }
        .sheet(item: $newShot) { shot in
            PrepareEspressoView(shot: shot, onAdd: { addShot(shot) })
        }
    }

    func prepareShot() {
        let recipe = bean.sortedShots.first?.recipe ?? Recipe(dose: 18, grind: 5)
        let optimalYield = recipe.dose * 2
        newShot = EspressoShot(
            recipe: recipe,
            yield: optimalYield,
            brewTime: (optimalYield / 1.2).rounded(.up)
        )
    }

    func addShot(_ shot: EspressoShot) {
        shot.bean = bean
        modelContext.insert(shot)
        bean.shots.append(shot)
    }

    func deleteShots(at offsets: IndexSet) {
        let shotsToDelete = offsets.map { bean.sortedShots[$0] }
        for shot in shotsToDelete {
            if let index = bean.shots.firstIndex(of: shot) {
                bean.shots.remove(at: index)
            }
        }
    }
}

#Preview {
    NavigationStack {
        EditCoffeeBeanView(
            bean: .example,
            path: .constant(NavigationPath()),
        )
    }
}
