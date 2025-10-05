import SwiftUI

struct EspressoShotSummaryView: View {
    let shot: EspressoShot

    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text(shot.recipe.formatted())
                    .font(.headline)
                Text(shot.date, format: .dateTime.month().day().hour().minute())
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            Spacer()
            VStack(alignment: .trailing) {
                Text("Ratio")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Text("\(shot.ratio, specifier: "%.2f")")
                    .font(.title3.bold())
            }
            RangeIndicator(value: shot.ratio, in: 1.8...2.2)
                .font(.title2)
        }
    }
}

#Preview {
    List {
        EspressoShotSummaryView(shot: .example)
        EspressoShotSummaryView(
            shot: .init(
                date: .now.addingTimeInterval(-600),
                recipe: .init(dose: 18.0, grind: 5),
                yield: 36,
                brewTime: 30
            )
        )
        EspressoShotSummaryView(
            shot: .init(
                date: .now.addingTimeInterval(-86800),
                recipe: .init(dose: 18.0, grind: 5),
                yield: 32,
                brewTime: 31
            )
        )
    }
}
