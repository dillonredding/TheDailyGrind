enum PressureLevel: String, CaseIterable, Codable, Identifiable {
    case high = "High"
    case good = "Good"
    case low = "Low"
    case unknown = "Unknown"

    var id: String { rawValue }
    var displayName: String { rawValue }
}
