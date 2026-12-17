import SwiftUI
import PlaygroundSupport

/*:
# 🚚 Exercise: Good Names
You inherited this code. 😩 The only clue is a sticky note:

 > 📝 **Truck loading guide**
 >
 > 🍊 Pallets of oranges weigh 100 lbs
 >
 > 🍉 Pallets of watermelons weigh 200 lbs
 >
 > ⚖️ Load the left, then the right, and keep it as balanced as possible. How many on each side? Melons always go together.
 */
let oc = 14
let wc = 3
let ow = 100
let ww = 200
let to = oc * ow
let tw = wc * ww
let ttl = to + tw
let es = ttl / 2
let lhso = es / ow
let rhso = oc - lhso
/*:
 - Experiment: ✍️ Rename every constant so the code makes sense **without** the note.

 The truck below uses the old names. When you rename a constant, you’ll get an error 🛑 until you update the truck too. Every place that uses a name has to agree!

 - callout(Tip 💡): Refactor > Rename doesn’t work in this playground. Rename each use manually here; in an Xcode project, Control-click a name and choose **Refactor > Rename** to change it everywhere at once.
 */
struct TruckPlan: View {
    var body: some View {
        VStack(spacing: 12) {
            Text("Truck Loading Plan")
                .font(.largeTitle)
                .bold()
            TruckView(leftOranges: lhso, rightOranges: rhso, watermelons: wc)
        }
        .padding()
        .frame(width: 480, height: 420)
    }
}

PlaygroundPage.current.setLiveView(TruckPlan())
/*:
  _Copyright © 2023 Apple Inc._

 _SwiftUI views, diagrams, and layout updates added in 2026 for the Swift Associate workshop._

 _Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:_

 _The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software._

 _THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE._

[Previous](@previous)  |  page 14 of 14
 */
