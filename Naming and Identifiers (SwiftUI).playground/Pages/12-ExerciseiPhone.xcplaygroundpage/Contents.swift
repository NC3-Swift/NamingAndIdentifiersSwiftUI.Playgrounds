import SwiftUI
import PlaygroundSupport

/*:
# 📱 Exercise: What Fits on Your iPhone?
How many minutes of video 🎬 can you fit on this phone?

 - 📦 The phone holds **8 GB**.
 - 📂 **3 GB** is already used.
 - 🔢 1 GB is about **1000 MB**.
 - 🎬 1 minute of video takes **150 MB**.
 */
/*:
 - callout(Exercise ✍️): Write your own constants this time, no starter code! Name your final answer `minutesOfVideo`.\
 _Hint_: Do all your math in megabytes (MB).
 */



/*:
 ---
 ### 🎬 Show Your Answer
 Delete the opening and closing block comment marker lines to turn on the view.
 */
/*
struct StorageAnswer: View {
    var body: some View {
        VStack(spacing: 14) {
            Text("📱 What Fits?")
                .font(.largeTitle)
                .bold()
            BigNumber("Minutes of video", minutesOfVideo, suffix: " min", color: .indigo)
            Text(String(repeating: "🎬", count: minutesOfVideo))
                .font(.title)
            Text("One 🎬 for every minute of video")
                .foregroundStyle(.secondary)
        }
        .padding()
        .frame(width: 480, height: 520)
    }
}

PlaygroundPage.current.setLiveView(StorageAnswer())
*/
/*:
[Previous](@previous)  |  page 12 of 14  |  [Next: Exercise: Fixing Your Morning](@next)
 */
