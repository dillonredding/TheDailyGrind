import SwiftUI

struct PressureLevelPicker: View {
    @Binding var selection: PressureLevel

    var body: some View {
        Picker("Pressure", selection: $selection) {
            ForEach(PressureLevel.allCases) { level in
                Text(level.displayName).tag(level)
            }
        }
    }
}

#Preview {
    PressureLevelPicker(selection: .constant(.good))
}
