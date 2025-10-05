import SwiftUI

struct PrepareEspressoView: View {
    @Bindable var shot: EspressoShot
    var onAdd: () -> Void

    @Environment(\.dismiss) var dismiss

    // TODO: move these to AppSettings
    let grindRange = 1.0...16.0
    let grindStep = 1.0

    var body: some View {
        NavigationStack {
            Form {
                Section("Dose") {
                    Stepper(
                        "\(shot.recipe.dose, specifier: "%.1f")g",
                        value: $shot.recipe.dose,
                        in: 15...25,
                        step: 0.1
                    )
                }
                Section("Grind Setting") {
                    Stepper(
                        "\(shot.recipe.grind, specifier: "%.0f")",
                        value: $shot.recipe.grind,
                        in: grindRange,
                        step: grindStep
                    )
                }
                NavigationLink {
                    ExtractEspressoView(shot: shot, onAdd: addShot)
                } label: {
                    Label("Extract", systemImage: "cup.and.heat.waves")
                }
            }
            .navigationTitle("Prepare")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
        }
    }

    func addShot() {
        onAdd()
        dismiss()
    }
}

#Preview {
    PrepareEspressoView(shot: .example, onAdd: {})
}
