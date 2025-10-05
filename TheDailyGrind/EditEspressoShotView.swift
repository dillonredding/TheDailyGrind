import SwiftUI

struct EditEspressoShotView: View {
    @Bindable var shot: EspressoShot

    @FocusState private var isFocused: Bool

    // TODO: move these to AppSettings
    let grindRange = 1.0...16.0
    let grindStep = 1.0

    // TODO: add fields to EspressoShot
    @State private var temperature = 93.0
    @State private var pressure = 9.0

    var body: some View {
        Form {
            Section("Recipe") {
                Stepper(
                    "\(shot.recipe.dose, specifier: "%.1f")g in",
                    value: $shot.recipe.dose,
                    in: 15...25,
                    step: 0.1
                )
                Stepper(
                    "Ground at a \(shot.recipe.grind, specifier: "%.0f")",
                    value: $shot.recipe.grind,
                    in: grindRange,
                    step: grindStep
                )
            }

            Section("Extraction") {
                DatePicker("Date", selection: $shot.date)
                PressureLevelPicker(selection: $shot.pressure)
                HStack {
                    Text("Brew Time (s)")
                    TextField("Brew Time (s)", value: $shot.brewTime, format: .number)
                        .keyboardType(.decimalPad)
                        .multilineTextAlignment(.trailing)
                        .focused($isFocused)
                }
                HStack {
                    Text("Yield (g)")
                    TextField("Yield (g)", value: $shot.yield, format: .number.precision(.fractionLength(1)))
                        .keyboardType(.decimalPad)
                        .multilineTextAlignment(.trailing)
                        .focused($isFocused)
                }
                FlavorCategoryPicker(selection: $shot.flavor)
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
//                HStack {
//                    Text("Estimated Result")
//                    Spacer()
//                    Text(shot.result.rawValue)
//                        .font(.headline)
//                    ExtractionResultIcon(result: shot.result)
//                }
            }

            Section("Notes") {
                TextField("", text: $shot.notes, axis: .vertical)
                    .focused($isFocused)
            }
        }
        .navigationTitle("Espresso Shot")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItemGroup(placement: .keyboard) {
                Spacer()
                Button("Done") {
                    isFocused = false
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        EditEspressoShotView(shot: .example)
    }
}
