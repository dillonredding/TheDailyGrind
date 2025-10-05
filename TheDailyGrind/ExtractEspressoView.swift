import SwiftUI

struct ExtractEspressoView: View {
    @Bindable var shot: EspressoShot
    var onAdd: () -> Void

    enum Field {
        case brewTime, notes, yield
    }
    let fields: [Field] = [.brewTime, .yield, .notes]
    @FocusState private var focused: Field?
    var focusedOnFirstField: Bool { focused == fields.first }
    var focusedOnLastField: Bool { focused == fields.last }


//    init(recipe: Recipe, history: [Extraction], onAdd: @escaping (Extraction) -> Void) {
//        let optimalYield = recipe.dose * 2
//        self.extraction = Extraction(
//            yield: history.average(\.yield) ?? optimalYield,
//            duration: history.average(\.duration) ?? (optimalYield / 1.2).rounded(.up)
//        )
//        self.onAdd = onAdd
//    }

    var body: some View {
        Form {
            Section {
                DatePicker("Date", selection: $shot.date)
                PressureLevelPicker(selection: $shot.pressure)
                HStack {
                    Text("Duration (seconds)")
                    TextField("Duration", value: $shot.brewTime, format: .number)
                        .keyboardType(.decimalPad)
                        .multilineTextAlignment(.trailing)
                        .focused($focused, equals: .brewTime)
                }
                HStack {
                    Text("Yield (grams)")
                    TextField("Yield", value: $shot.yield, format: .number.precision(.fractionLength(1)))
                        .keyboardType(.decimalPad)
                        .multilineTextAlignment(.trailing)
                        .focused($focused, equals: .yield)
                }
                FlavorCategoryPicker(selection: $shot.flavor)
                TextField("Notes", text: $shot.notes, axis: .vertical)
                    .focused($focused, equals: .notes)
            }

            Section("Analysis") {
                HStack {
                    Text("Ratio")
                    Spacer()
                    Text("\(shot.ratio, specifier: "%.2f") (\(shot.category))")
                        .font(.headline)
                    RangeIndicator(value: shot.ratio, in: EspressoShot.optimalRatioRange)
                }
                HStack {
                    Text("Extraction Rate")
                    Spacer()
                    Text("\(shot.extractionRate, specifier: "%.2f")g/s")
                        .font(.headline)
                    RangeIndicator(value: shot.extractionRate, in: EspressoShot.optimalExtractionRateRange)
                }
            }
        }
        .navigationTitle("Extract")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .confirmationAction) {
                Button("Add", action: onAdd)
            }
            ToolbarItemGroup(placement: .keyboard) {
                Button("", systemImage: "chevron.up") {
                    shiftFocus(by: -1)
                }
                .disabled(focusedOnFirstField)
                Button("", systemImage: "chevron.down") {
                    shiftFocus(by: 1)
                }
                .disabled(focusedOnLastField)
                Spacer()
                Button("Done") {
                    focused = nil
                }
            }
        }
        .onAppear(perform: setIdealExtraction)
    }

    func shiftFocus(by offset: Int) {
        guard let currentField = focused else { return }
        guard let index = fields.firstIndex(of: currentField) else { return }

        let newIndex = index + offset
        if fields.indices.contains(newIndex) {
            focused = fields[newIndex]
        }
    }

    func setIdealExtraction() {
//        let shotsWithTheSameRecipe = bean.shots.filter { $0.recipe == shot.recipe }
//        if shotsWithTheSameRecipe.isEmpty {
            let optimalYield = shot.recipe.dose * 2
            shot.yield = optimalYield
            shot.brewTime = (optimalYield / 1.2).rounded(.up)
//        } else {
//            shot.yield = shotsWithTheSameRecipe.average(\.yield)
//            shot.brewTime = shotsWithTheSameRecipe.average(\.brewTime)
//        }
        shot.date = .now
    }
}

#Preview {
    NavigationStack {
        ExtractEspressoView(
            shot: .example,
            onAdd: {}
        )
    }
}
