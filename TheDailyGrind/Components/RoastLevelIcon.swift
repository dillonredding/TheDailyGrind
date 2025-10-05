import SwiftUI

struct RoastLevelIcon: View {
    var roastLevel: String

    let offColor = Color.gray.opacity(0.25)

    var onColor: Color {
        switch roastLevel {
        case "Light": Color(red: 1, green: 0.83, blue: 0.47)
        case "Medium": Color(red: 1, green: 0.62, blue: 0.27)
        case "Dark": Color(red: 0.97, green: 0.40, blue: 0)
        default: .brown
        }
    }

    var secondSegmentColor: Color {
        roastLevel != "Light" ? onColor : offColor
    }

    var thirdSegmentColor: Color {
        roastLevel == "Dark" ? onColor : offColor
    }

    var body: some View {
        ZStack {
            Arc(
                startAngle: .degrees(4),
                endAngle: .degrees(116)
            )
            .stroke(onColor, lineWidth: 3)
            Arc(
                startAngle: .degrees(124),
                endAngle: .degrees(236)
            )
            .stroke(secondSegmentColor, lineWidth: 3)
            Arc(
                startAngle: .degrees(244),
                endAngle: .degrees(356)
            )
            .stroke(thirdSegmentColor, lineWidth: 3)
        }
    }
}

#Preview {
    VStack {
        RoastLevelIcon(roastLevel: "Light")
            .padding()
            .frame(width: 200, height: 200)
        RoastLevelIcon(roastLevel: "Medium")
            .padding()
            .frame(width: 200, height: 200)
        RoastLevelIcon(roastLevel: "Dark")
            .padding()
            .frame(width: 200, height: 200)
    }
}
