import Foundation
import Testing
@testable import TheDailyGrind

struct ExtractionResultTests {
    let recipe = Recipe(dose: 18, grind: 5)

    @Test(arguments: [
        // low ratio, normal extraction rate
        (yield: 30, brewTime: 20, ExtractionResult.over),
        // low ratio, slow extraction rate
        (yield: 30, brewTime: 30, ExtractionResult.over),
        // normal ratio, slow extraction rate
        (yield: 35, brewTime: 35, ExtractionResult.over),
        // normal ratio, normal extraction rate
        (yield: 35, brewTime: 25, ExtractionResult.balanced),
        // normal ratio, fast extraction rate
        (yield: 35, brewTime: 20, ExtractionResult.under),
        // high ratio, fast extraction rate
        (yield: 40, brewTime: 25, ExtractionResult.under),
        // high ratio, normal extraction rate
        (yield: 40, brewTime: 30, ExtractionResult.under),
        // low ratio, fast extraction rate
        (yield: 30, brewTime: 15, ExtractionResult.unsure),
        // high ratio, slow extraction rate
        (yield: 40, brewTime: 35, ExtractionResult.unsure),
    ])
    func testBalancedShot(yield: Double, brewTime: Double, expectedResult: ExtractionResult) {
        let shot = EspressoShot(
            recipe: recipe,
            yield: yield,
            brewTime: brewTime,
            bean: .example
        )

        #expect(shot.result == expectedResult)
    }
}
