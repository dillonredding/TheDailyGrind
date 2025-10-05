import Foundation
import Testing
@testable import TheDailyGrind

struct CoffeeBeanTests {
    let bean: CoffeeBean

    init() {
        bean = CoffeeBean(
            name: "Test",
            roastLevel: "Dark"
        )
    }

    @Test func testEmptyShots() {
        #expect(bean.shots.isEmpty)
        #expect(bean.lastShotDate == nil)
    }

    @Test func testSingleShot() {
        let shot = EspressoShot(
            date: .now,
            recipe: .init(dose: 18, grind: 5),
            yield: 36,
            brewTime: 30
        )
        bean.shots = [shot]

        #expect(bean.shots == [shot])
        #expect(bean.lastShotDate == shot.date)
    }

    @Test func testComparison() {
        let date = Date.now
        bean.shots = [
            .init(
                date: date,
                recipe: .init(dose: 18, grind: 5),
                yield: 36,
                brewTime: 30
            )
        ]
        let beans = [
            bean,
            .init(
                name: "Another Test",
                roastLevel: "Dark",
                shots: [
                    .init(
                        date: date.addingTimeInterval(-500),
                        recipe: .init(dose: 18, grind: 5),
                        yield: 36,
                        brewTime: 30
                    )
                ]
            )
        ]

        #expect(beans.sorted().last == bean)
    }
}
