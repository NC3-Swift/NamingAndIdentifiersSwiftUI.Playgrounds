import SwiftUI
import PlaygroundSupport

/*:
# 🐫 Identifiers and Camel Case
 - A name in Swift is officially called an **identifier**. You’ll see that word in error messages.
 - No spaces allowed. Run the words together.
 - Start lowercase, then capitalize each new word. That’s **camel case**.

 ![Camel case examples](camelcase.png)
 */
let numberOfRabbits = 6 + 2

let numberOfCats = 5 - 1

let numberOfTurtles = 2 + 1

let numberOfHamsters = 1 + 1

let totalNumberOfAnimals = numberOfRabbits + numberOfCats + numberOfTurtles + numberOfHamsters

let totalNumberOfMammals = numberOfRabbits + numberOfCats + numberOfHamsters
/*:
 - Experiment: New pets are coming! Declare a new constant for each one, then add it to the totals.
 */
/*:
 - 🐷 A pot-bellied pig (a mammal)
 - 🐟 A fish (not a mammal)
 - 🐍 A snake (definitely not a mammal)
 */
/*:
 ---
 ### 🪧 Update the Sign
 The new animals’ lines are turned off with `//`. After you declare each constant, delete the `//` in front of its line. Use autocompletion so the names match!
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
            // AnimalRow("🐷", "Pigs", count: numberOfPigs, color: .pink)
            // AnimalRow("🐟", "Fish", count: numberOfFish, color: .teal)
            // AnimalRow("🐍", "Snakes", count: numberOfSnakes, color: .green)
            HStack {
                BigNumber("Total animals", totalNumberOfAnimals, color: .purple)
                BigNumber("Total mammals", totalNumberOfMammals, color: .blue)
            }
        }
        .padding()
        .frame(width: 480, height: 900)
    }
}

PlaygroundPage.current.setLiveView(PetShowSign())
/*:
 - callout(Error? 🛑): *Cannot find 'numberOfPig' in scope* means the **identifier** doesn’t match. Check spelling and capital letters.

[Previous](@previous)  |  page 6 of 14  |  [Next: Choosing Good Names](@next)
 */
