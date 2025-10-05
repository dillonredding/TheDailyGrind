import SwiftUI

struct ExtractionResultIcon: View {
    let result: ExtractionResult

    var body: some View {
        switch result {
        case .balanced:
            Image(systemName: "checkmark.circle")
                .foregroundStyle(.green)
        case .over:
            Image(systemName: "arrowshape.up.circle")
                .foregroundStyle(.red)
        case .under:
            Image(systemName: "arrowshape.down.circle")
                .foregroundStyle(.yellow)
        case .unsure:
            Image(systemName: "questionmark.circle")
                .foregroundStyle(.gray)
        }
    }
}

#Preview {
    ExtractionResultIcon(result: .balanced)
    ExtractionResultIcon(result: .over)
    ExtractionResultIcon(result: .under)
    ExtractionResultIcon(result: .unsure)
}
