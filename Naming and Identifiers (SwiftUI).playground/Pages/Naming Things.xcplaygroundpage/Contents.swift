import SwiftUI
import PlaygroundSupport

/*:
# 🏷 Naming Things
In Swift, you give a value a name by declaring a **constant** with `let`:

 ![let numberOfRabbits = 6, with each part labeled](declaration.png)
 */
let numberOfRabbits = 6

let numberOfCats = 5

let numberOfTurtles = 2

let numberOfHamsters = 1
//: ➕ Now use the **names** to do the math:
let totalNumberOfAnimals = numberOfRabbits + numberOfCats + numberOfTurtles + numberOfHamsters

let totalNumberOfMammals = numberOfRabbits + numberOfCats + numberOfHamsters
/*:
 ---
 ### ✨ See It in SwiftUI
 This sign uses your **names**, not copies of the numbers. Change one `let` above, run the page ▶︎, and the sign updates by itself.

 _You’ll learn how to build views like this on Day 2._
 */
struct PetShowSign: View {
    var body: some View {
        VStack(spacing: 10) {
            Text("🐾 Pet Show")
                .font(.largeTitle)
                .bold()
            AnimalRow("🐰", "Rabbits", count: numberOfRabbits, color: .pink)
            AnimalRow("🐱", "Cats", count: numberOfCats, color: .orange)
            AnimalRow("🐢", "Turtles", count: numberOfTurtles, color: .green)
            AnimalRow("🐹", "Hamsters", count: numberOfHamsters, color: .brown)
            HStack {
                BigNumber("Total animals", totalNumberOfAnimals, color: .purple)
                BigNumber("Total mammals", totalNumberOfMammals, color: .blue)
            }
        }
        .padding()
        .frame(width: 480, height: 640)
    }
}

PlaygroundPage.current.setLiveView(PetShowSign())
/*:
 - Experiment: Make these updates. Change **only** the `let` lines above.
   - 🐰🐰 Two more people are bringing a rabbit.
   - 🐱 One of the cats can’t make it.
   - 🐢 The sick turtle feels better and is coming.
   - 🐹 Another person is bringing a hamster.
 */
/*:

 - callout(Tip 💡): You can do math right in the declaration: `let numberOfRabbits = 6 + 2`

[Previous](@previous)  |  page 4 of 14  |  [Next: Typing Names and Autocompletion](@next)
 */
