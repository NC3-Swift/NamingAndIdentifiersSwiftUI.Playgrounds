// Shared SwiftUI building blocks for the pages in this playground.
// Students don't need to read this file. The pages use these views
// like LEGO bricks, so the code on each page stays short and readable.

import SwiftUI

/// A colored card that draws one emoji for each animal, with the count on the right.
public struct AnimalRow: View {
    let emoji: String
    let name: String
    let count: Int
    let color: Color

    public init(_ emoji: String, _ name: String, count: Int, color: Color = .blue) {
        self.emoji = emoji
        self.name = name
        self.count = count
        self.color = color
    }

    public var body: some View {
        HStack(alignment: .center, spacing: 12) {
            VStack(alignment: .leading, spacing: 4) {
                Text(name)
                    .font(.headline)
                Text(String(repeating: emoji, count: max(count, 0)))
                    .font(.title)
            }
            Spacer()
            Text("\(count)")
                .font(.system(size: 34, weight: .bold, design: .rounded))
                .foregroundStyle(color)
        }
        .padding(12)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(color.opacity(0.18), in: RoundedRectangle(cornerRadius: 14))
    }
}

/// A big, bold number on a colored card.
public struct BigNumber: View {
    let title: String
    let value: Int
    let prefix: String
    let suffix: String
    let color: Color

    public init(_ title: String, _ value: Int, prefix: String = "", suffix: String = "", color: Color = .purple) {
        self.title = title
        self.value = value
        self.prefix = prefix
        self.suffix = suffix
        self.color = color
    }

    public var body: some View {
        VStack(spacing: 4) {
            Text(title)
                .font(.headline)
            Text("\(prefix)\(value)\(suffix)")
                .font(.system(size: 40, weight: .heavy, design: .rounded))
        }
        .foregroundStyle(.white)
        .padding(12)
        .frame(maxWidth: .infinity)
        .background(color.gradient, in: RoundedRectangle(cornerRadius: 14))
    }
}

/// One bar of a simple bar chart. The bar's length is value compared to maxValue.
public struct BarRow: View {
    let label: String
    let value: Int
    let maxValue: Int
    let prefix: String
    let suffix: String
    let color: Color

    public init(_ label: String, _ value: Int, maxValue: Int, prefix: String = "", suffix: String = "", color: Color = .blue) {
        self.label = label
        self.value = value
        self.maxValue = maxValue
        self.prefix = prefix
        self.suffix = suffix
        self.color = color
    }

    var fraction: CGFloat {
        guard maxValue > 0 else { return 0 }
        return min(max(CGFloat(value) / CGFloat(maxValue), 0), 1)
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack {
                Text(label)
                Spacer()
                Text("\(prefix)\(value)\(suffix)")
                    .bold()
            }
            GeometryReader { geometry in
                RoundedRectangle(cornerRadius: 6)
                    .fill(color.gradient)
                    .frame(width: geometry.size.width * fraction)
            }
            .frame(height: 18)
            .background(Color.gray.opacity(0.15), in: RoundedRectangle(cornerRadius: 6))
        }
    }
}

/// A meter that fills toward a goal and celebrates when the goal is reached.
public struct GoalMeter: View {
    let label: String
    let value: Int
    let goal: Int

    public init(_ label: String, value: Int, goal: Int) {
        self.label = label
        self.value = value
        self.goal = goal
    }

    public var body: some View {
        let reached = value >= goal
        VStack(spacing: 8) {
            Text(reached ? "🎉 Goal reached!" : "Keep going…")
                .font(.title2)
                .bold()
            BarRow(label, value, maxValue: goal, prefix: "$", color: reached ? .green : .orange)
            Text("Goal: $\(goal)")
                .foregroundStyle(.secondary)
        }
        .padding(12)
        .background((reached ? Color.green : Color.orange).opacity(0.15), in: RoundedRectangle(cornerRadius: 14))
    }
}

/// A card that turns green when money is made and red when money is lost.
public struct ProfitCard: View {
    let amount: Int

    public init(amount: Int) {
        self.amount = amount
    }

    public var body: some View {
        let makingMoney = amount >= 0
        VStack(spacing: 4) {
            Text(makingMoney ? "💰 Making money!" : "😬 Losing money")
                .font(.title2)
                .bold()
            Text("$\(amount)")
                .font(.system(size: 44, weight: .heavy, design: .rounded))
        }
        .foregroundStyle(.white)
        .padding(14)
        .frame(maxWidth: .infinity)
        .background((makingMoney ? Color.green : Color.red).gradient, in: RoundedRectangle(cornerRadius: 14))
    }
}

/// A top-down truck with oranges and watermelons loaded on each side.
public struct TruckView: View {
    let leftOranges: Int
    let rightOranges: Int
    let watermelons: Int

    public init(leftOranges: Int, rightOranges: Int, watermelons: Int) {
        self.leftOranges = leftOranges
        self.rightOranges = rightOranges
        self.watermelons = watermelons
    }

    func side(_ title: String, oranges: Int, melons: Int) -> some View {
        VStack(spacing: 6) {
            Text(title)
                .font(.headline)
            Text(String(repeating: "🍊", count: max(oranges, 0)))
                .font(.title)
            Text(String(repeating: "🍉", count: max(melons, 0)))
                .font(.title)
            Spacer(minLength: 0)
        }
        .padding(10)
        .frame(maxWidth: .infinity, minHeight: 160)
        .background(Color.brown.opacity(0.15), in: RoundedRectangle(cornerRadius: 10))
    }

    public var body: some View {
        VStack(spacing: 0) {
            Text("🚚 Front of truck")
                .font(.title3)
                .padding(6)
            HStack(spacing: 8) {
                side("Left", oranges: leftOranges, melons: 0)
                side("Right", oranges: rightOranges, melons: watermelons)
            }
            .padding(8)
            .background(Color.gray.opacity(0.25), in: RoundedRectangle(cornerRadius: 14))
        }
    }
}
