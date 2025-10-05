enum FlavorCategory: String, CaseIterable, Codable, Identifiable {
    case bitter = "Bitter or Burnt"
    case sweet = "Sweet and Balanced"
    case sour = "Sour or Thin"
    case unknown = "Unknown"

    var id: String { rawValue }
    var displayName: String { rawValue }
}
