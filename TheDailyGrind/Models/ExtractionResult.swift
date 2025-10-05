enum ExtractionResult: String {
    case under = "Under Extracted"
    case balanced = "Balanced"
    case over = "Over Extracted"
    case unsure = "Unsure"
}

extension EspressoShot {
    private var ratioResult: ExtractionResult {
        result(for: ratio, in: EspressoShot.optimalRatioRange)
    }

    private var extractionRateResult: ExtractionResult {
        result(for: extractionRate, in: EspressoShot.optimalExtractionRateRange)
    }

    private func result(for value: Double, in range: ClosedRange<Double>) -> ExtractionResult {
        if value < range.lowerBound {
            .over
        } else if value > range.upperBound {
            .under
        } else {
            .balanced
        }
    }

    var result: ExtractionResult {
        if ratioResult == extractionRateResult || ratioResult == .balanced {
            extractionRateResult
        } else if extractionRateResult == .balanced {
            ratioResult
        } else {
            .unsure
        }
    }
}
