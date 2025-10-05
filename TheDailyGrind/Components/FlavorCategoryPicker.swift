import SwiftUI

struct FlavorCategoryPicker: View {
    @Binding var selection: FlavorCategory

    var body: some View {
        Picker("Flavor", selection: $selection) {
            ForEach(FlavorCategory.allCases) { flavor in
                Text(flavor.displayName).tag(flavor)
            }
        }
    }
}

#Preview {
    FlavorCategoryPicker(selection: .constant(.bitter))
}
