import SwiftUI

struct RangeIndicator: View {
    let value: Double
    let range: ClosedRange<Double>

    init(value: Double, in range: ClosedRange<Double>) {
        self.value = value
        self.range = range
    }

    var body: some View {
        if value < range.lowerBound {
            Image(systemName: "arrowshape.down.circle")
                .foregroundStyle(.red)
        } else if value > range.upperBound {
            Image(systemName: "arrowshape.up.circle")
                .foregroundStyle(.yellow)
        } else {
            Image(systemName: "checkmark.circle")
                .foregroundStyle(.green)
        }
    }
}

#Preview {
    RangeIndicator(value: 1.6, in: 1.8...2.2)
    RangeIndicator(value: 1.8, in: 1.8...2.2)
    RangeIndicator(value: 2.0, in: 1.8...2.2)
    RangeIndicator(value: 2.2, in: 1.8...2.2)
    RangeIndicator(value: 2.4, in: 1.8...2.2)
}
