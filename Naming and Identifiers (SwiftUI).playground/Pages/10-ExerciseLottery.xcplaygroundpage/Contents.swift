import SwiftUI
import PlaygroundSupport

/*:
# 🎟 Exercise: Lottery Tickets
Your friend is now running the town lottery, and you get **1/10 of the profit**! 🤑

 - 💰 The jackpot is **half** of the ticket money.
 - 🎯 Goal: get your cut to **$100 or more**.
 */
/*:
 - callout(Exercise ✍️): Change only these four values:
 */
let ticketsSold = 1000
let ticketPrice = 1
let printingCosts = 20
let advertising = 50
//: 🔒 These calculations stay the same. They use the names above.
let totalTakings = ticketPrice * ticketsSold
let jackpot = totalTakings / 2
let totalExpenses = printingCosts + advertising
let profit = totalTakings - jackpot - totalExpenses
let programmersCut = profit / 10
let friendsCut = profit - programmersCut

struct LotteryBoard: View {
    var body: some View {
        VStack(spacing: 14) {
            Text("🎟️ Town Lottery")
                .font(.largeTitle)
                .bold()
            BarRow("Ticket sales", totalTakings, maxValue: totalTakings, prefix: "$", color: .blue)
            BarRow("Jackpot", jackpot, maxValue: totalTakings, prefix: "$", color: .yellow)
            BarRow("Expenses", totalExpenses, maxValue: totalTakings, prefix: "$", color: .red)
            BarRow("Profit", profit, maxValue: totalTakings, prefix: "$", color: .green)
            BarRow("Friend’s cut", friendsCut, maxValue: totalTakings, prefix: "$", color: .purple)
            GoalMeter("Your cut", value: programmersCut, goal: 100)
        }
        .padding()
        .frame(width: 480, height: 600)
    }
}

PlaygroundPage.current.setLiveView(LotteryBoard())
/*:
 - callout(Challenge 🏆): Can you reach the goal by changing only **one** value?

[Previous](@previous)  |  page 11 of 14  |  [Next: Exercise: What Fits on Your iPhone?](@next)
 */
