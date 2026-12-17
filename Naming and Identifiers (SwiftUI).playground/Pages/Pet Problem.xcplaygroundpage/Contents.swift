import SwiftUI
import PlaygroundSupport

/*:
# 🐾 The Pet Problem
Your friend is running a pet show 🎪 and needs to know:
 - How many of **each** animal is coming
 - The **total** number of animals
 - The total number of **mammals**

All you have is a laptop with Xcode. Let’s try using comments and numbers:
 */
// Number Of Rabbits
5

// Number Of Cats
4

// Number Of Turtles
3

//: Now let the playground do the math:
// Total Number Of Animals
5 + 4 + 3

// Total Number Of Mammals
5 + 4
/*:
 ---
 ### 🪧 The Sign
 The sign below has its **own copy** of each number. When the numbers change, you have to update the sign too.
 */
struct PetShowSign: View {
    var body: some View {
        VStack(spacing: 10) {
            Text("🐾 Pet Show")
                .font(.largeTitle)
                .bold()
            AnimalRow("🐰", "Rabbits", count: 5, color: .pink)
            AnimalRow("🐱", "Cats", count: 4, color: .orange)
            AnimalRow("🐢", "Turtles", count: 3, color: .green)
            HStack {
                BigNumber("Total animals", 5 + 4 + 3, color: .purple)
                BigNumber("Total mammals", 5 + 4, color: .blue)
            }
        }
        .padding()
        .frame(width: 480, height: 560)
    }
}

PlaygroundPage.current.setLiveView(PetShowSign())
/*:
 - Experiment: The news keeps coming in! Update the code **and** the sign for each change:
   - 🐰 Another person is bringing a rabbit.
   - 🐢 One of the turtles is sick and won’t come.
   - 🐱 Another person is bringing a cat.
   - 🐹 Someone is bringing a hamster (a mammal). Add a new comment and number for it.
 */
/*:

 - callout(Think about it 🤔): How many places did you have to change for **one** extra rabbit? Is there a better way?

[Previous](@previous)  |  page 2 of 14  |  [Next: Pet Problem Recap](@next)
 */
