import SwiftUI
import PlaygroundSupport

/*:
# 🎸 Exercise: Putting on a Show
The pet show was a hit! 🎉 Now your friend is putting on a concert. Will it **make** money or **lose** money?

 - 🎟 Tickets: **$10** each
 - 🏢 Room rental: **$1000**
 - 🖨 Posters: **$40**

Here’s the math without names:
 */
// Number Of Tickets
150

// Ticket Price
10

// Room Rental Fee
1000

// Poster Cost
40

// Total Ticket Value
150 * 10

// Total Expenses
1000 + 40

// Total Income Of Show
(150 * 10) - (1000 + 40)
/*:
 - callout(Exercise ✍️): Rewrite it using `let` constants. The first one is done for you.
 */
let numberOfTickets = 150

/*:
 ---
 ### 📊 Concert Report
 Delete the comment marker lines (slash-star above the code, star-slash below it) to turn on the report. It uses these names:
 - `numberOfTickets`
 - `ticketPrice`
 - `totalTicketValue`
 - `totalExpenses`
 - `totalIncomeOfShow`

 Used different names? Change them in the report to match.
 */
/*
struct ShowReport: View {
    var body: some View {
        VStack(spacing: 14) {
            Text("🎸 Concert Report")
                .font(.largeTitle)
                .bold()
            Text(String(repeating: "🎟️", count: numberOfTickets / 10))
                .font(.title2)
            Text("Each 🎟️ is 10 tickets at $\(ticketPrice) each")
                .foregroundStyle(.secondary)
            BarRow("Ticket money", totalTicketValue, maxValue: totalTicketValue, prefix: "$", color: .green)
            BarRow("Expenses", totalExpenses, maxValue: totalTicketValue, prefix: "$", color: .red)
            ProfitCard(amount: totalIncomeOfShow)
        }
        .padding()
        .frame(width: 480, height: 600)
    }
}

PlaygroundPage.current.setLiveView(ShowReport())
*/
/*:
 - Experiment: Change `numberOfTickets`. How many tickets does your friend need to sell so the card turns green? 💚

[Previous](@previous)  |  page 10 of 14  |  [Next: Exercise: Lottery Tickets](@next)
 */
