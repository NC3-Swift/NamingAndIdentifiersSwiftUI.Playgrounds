import SwiftUI
import PlaygroundSupport

/*:
# ☀️ Exercise: Fixing Your Morning
Design your ideal morning routine! ⏰

 - callout(Step 1 ✍️): Make a constant for each thing you do before leaving home. Set it to the number of minutes it takes.\
 Ideas: 🪥 `brushTeeth` · 🚿 `shower` · 👕 `chooseClothes` · 🏃 `goJogging` · 🥪 `fixLunch` · 📸 `uploadPhotos`
 */
let brushTeeth = 3
// Add more here...

/*:
 - callout(Step 2 ➕): Add them all up in a constant named `totalMorningTime`. Does it match a real morning?

 - callout(Step 3 🗂): Make group totals:
   - ✅ `haveToDoTime` for things you **have** to do
   - ❤️ `likeToDoTime` for things you **like** to do
   - 😐 Optional: a third group for things you don’t have to do **and** don’t like
 */

/*:
 ---
 ### 📊 My Morning Plan
 Delete the (slash-star above the code, star-slash below it) to see your morning as a chart.
*/

/*
struct MorningPlan: View {
    var body: some View {
        VStack(spacing: 14) {
            Text("☀️ My Morning")
                .font(.largeTitle)
                .bold()
            BarRow("Have to do", haveToDoTime, maxValue: totalMorningTime, suffix: " min", color: .blue)
            BarRow("Like to do", likeToDoTime, maxValue: totalMorningTime, suffix: " min", color: .pink)
            BigNumber("Total time", totalMorningTime, suffix: " min", color: .orange)
            Text(String(repeating: "⏰", count: totalMorningTime / 10))
                .font(.title)
            Text("Each ⏰ is 10 minutes")
                .foregroundStyle(.secondary)
        }
        .padding()
        .frame(width: 480, height: 520)
    }
}

PlaygroundPage.current.setLiveView(MorningPlan())
*/
/*:
 - Experiment: 🤔 How short a shower gives you 10 more minutes with friends? What would your **ideal** morning look like? Change the numbers and watch the chart.

[Previous](@previous)  |  page 13 of 14  |  [Next: Exercise: Good Names](@next)
 */
