import SwiftUI
import PlaygroundSupport

/*:
# 🌟 Choosing Good Names
Good names make code easy to read, for you **and** for others.

 - ✅ `numberOfRabbits` says exactly what it is.
 - 🤔 `nr` means number of… rabbits? rats?
 - ❌ `n1` means… no idea.
 */
/*:
 - callout(Just for fun 🎉): Swift lets you use emoji as names! Here’s the pet show with emoji names.
 */
let 🐰 = 8
let 🐱 = 4
let 🐹 = 2
let 🐢 = 3
let 🐍 = 1
let 🐷 = 1
let 🐟 = 1

let totalNumberOfAnimals = 🐰 + 🐱 + 🐹 + 🐢 + 🐍 + 🐷 + 🐟

let totalNumberOfMammals = 🐰 + 🐱 + 🐹 + 🐷

struct EmojiSign: View {
    var body: some View {
        VStack(spacing: 10) {
            AnimalRow("🐰", "🐰", count: 🐰, color: .pink)
            AnimalRow("🐱", "🐱", count: 🐱, color: .orange)
            AnimalRow("🐹", "🐹", count: 🐹, color: .brown)
            AnimalRow("🐢", "🐢", count: 🐢, color: .green)
            AnimalRow("🐍", "🐍", count: 🐍, color: .mint)
            AnimalRow("🐷", "🐷", count: 🐷, color: .pink)
            AnimalRow("🐟", "🐟", count: 🐟, color: .teal)
            HStack {
                BigNumber("Total animals", totalNumberOfAnimals, color: .purple)
                BigNumber("Total mammals", totalNumberOfMammals, color: .blue)
            }
        }
        .padding()
        .frame(width: 480, height: 900)
    }
}

PlaygroundPage.current.setLiveView(EmojiSign())
/*:
 - callout(Why not use emoji? 🤷): Emoji are hard to tell apart at a glance, and there isn’t one for everything. Someone’s bringing a pet tarantula… 🕷? Words always work.

[Previous](@previous)  |  page 7 of 14  |  [Next: Programmer Talk](@next)
 */
