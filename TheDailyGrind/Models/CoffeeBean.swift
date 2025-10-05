import Foundation
import SwiftData

@Model
class CoffeeBean: Codable {
    enum CodingKeys: String, CodingKey {
        case name
        case roaster
        case roastLevel
        case shots
    }

    var name: String
    var roaster: String = ""
    var roastLevel: String
    @Relationship(deleteRule: .cascade, inverse: \EspressoShot.bean)
    var shots: [EspressoShot]

    init(
        name: String,
        roaster: String = "",
        roastLevel: String,
        shots: [EspressoShot] = [EspressoShot]()
    ) {
        self.name = name
        self.roaster = roaster
        self.roastLevel = roastLevel
        self.shots = shots
    }

    required init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.name = try container.decode(String.self, forKey: .name)
        self.roaster = try container.decode(String.self, forKey: .roaster)
        self.roastLevel = try container.decode(String.self, forKey: .roastLevel)
        self.shots = try container.decode([EspressoShot].self, forKey: .shots)
    }

    func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encode(roaster, forKey: .roaster)
        try container.encode(roastLevel, forKey: .roastLevel)
        try container.encode(shots, forKey: .shots)
    }

    #if DEBUG
    static let example = CoffeeBean(
        name: "Espresso Roast",
        roastLevel: "Dark"
    )
    #endif
}

extension CoffeeBean {
    var lastShotDate: Date? {
        shots.map(\.date).max()
    }

    var lastShotDateFormatted: String? {
        lastShotDate?.formatted(.dateTime.day().month().hour().minute())
    }

    var hasShots: Bool {
        shots.isEmpty == false
    }

    var sortedShots: [EspressoShot] {
        shots.sorted(by: >)
    }
}

extension CoffeeBean: Comparable {
    static func < (left: CoffeeBean, right: CoffeeBean) -> Bool {
        if let leftLastShotDate = left.lastShotDate,
           let rightLastShotDate = right.lastShotDate {
            leftLastShotDate < rightLastShotDate
        } else if left.lastShotDate == nil {
            false
        } else {
            true
        }
    }
}
