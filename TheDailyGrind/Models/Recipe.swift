import Foundation

struct Recipe: Codable, Hashable {
    var dose: Double
    var grind: Double

    func formatted() -> String {
        dose.formatted(.number.precision(.fractionLength(1))) +
        "g @ " +
        grind.formatted()
    }
}

extension Recipe: Comparable {
    static func < (left: Recipe, right: Recipe) -> Bool {
        (left.grind, left.dose) < (right.grind, right.dose)
    }
}
