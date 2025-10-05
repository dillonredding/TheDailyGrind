import Foundation
import SwiftData

@Model
class EspressoShot: Codable {
    enum CodingKeys: String, CodingKey {
        case date
        case recipe
        case pressure
        case yield
        case brewTime
        case flavor
        case notes
    }

    var date: Date
    var recipe: Recipe
    var pressure: PressureLevel
    var yield: Double
    var brewTime: Double
    var flavor: FlavorCategory
    var notes: String
    var bean: CoffeeBean?

    init(
        date: Date = Date.now,
        recipe: Recipe,
        pressure: PressureLevel = .good,
        yield: Double,
        brewTime: Double,
        flavor: FlavorCategory = .unknown,
        notes: String = ""
    ) {
        self.date = date
        self.recipe = recipe
        self.pressure = pressure
        self.yield = yield
        self.brewTime = brewTime
        self.flavor = flavor
        self.notes = notes
    }

    required init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.date = try container.decode(Date.self, forKey: .date)
        self.recipe = try container.decode(Recipe.self, forKey: .recipe)
        self.pressure = try container.decode(PressureLevel.self, forKey: .pressure)
        self.yield = try container.decode(Double.self, forKey: .yield)
        self.brewTime = try container.decode(Double.self, forKey: .brewTime)
        self.flavor = try container.decode(FlavorCategory.self, forKey: .flavor)
        self.notes = try container.decode(String.self, forKey: .notes)
    }

    func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(date, forKey: .date)
        try container.encode(recipe, forKey: .recipe)
        try container.encode(pressure, forKey: .pressure)
        try container.encode(yield, forKey: .yield)
        try container.encode(brewTime, forKey: .brewTime)
        try container.encode(flavor, forKey: .flavor)
        try container.encode(notes, forKey: .notes)
    }

    #if DEBUG
    static let example = EspressoShot(
        recipe: .init(dose: 18, grind: 5),
        yield: 36,
        brewTime: 30
    )
    #endif
}

extension EspressoShot {
    var ratio: Double { yield / recipe.dose }

    var extractionRate: Double { yield / brewTime }

    var category: String {
        if ratio < 1.5 { "Ristretto" }
        else if ratio > 2.5 { "Lungo" }
        else { "Standard" }
    }

    // TODO: move to AppSettings
    static let optimalRatioRange = 1.8...2.2
    static let optimalExtractionRateRange = 1.2...1.5
}

extension EspressoShot: Comparable {
    static func < (left: EspressoShot, right: EspressoShot) -> Bool {
        left.date < right.date
    }
}

extension [EspressoShot] {
    func average(_ property: (EspressoShot) -> Double) -> Double {
        guard isEmpty == false else { return 0 }
        let sum = map(property).reduce(0, +)
        return sum / Double(count)
    }

    func variance(_ property: (EspressoShot) -> Double) -> Double {
        guard isEmpty == false else { return 0 }
        let sumOfSquares = map(property).reduce(0) { $0 + ($1 * $1) }
        let average = average(property)
        return sumOfSquares / Double(self.count) - (average * average)
    }

    func standardDeviation(_ property: (EspressoShot) -> Double) -> Double {
        return sqrt(variance(property))
    }
}
