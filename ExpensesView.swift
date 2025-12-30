import SwiftUI

struct ExpenseView: View {
    let trip: TripModel

    @State private var title = ""
    @State private var amount = ""

    var body: some View {
        VStack(spacing: 20) {

            Text("Expenses")
                .font(.largeTitle)
                .bold()

            Text("Trip: \(trip.name)")
                .foregroundColor(.secondary)

            TextField("Expense title", text: $title)
                .textFieldStyle(.roundedBorder)

            TextField("Amount", text: $amount)
                .keyboardType(.numberPad)
                .textFieldStyle(.roundedBorder)

            Button {
                // Core Data expense logic later
            } label: {
                Label("Add Expense", systemImage: "plus.circle.fill")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.black)
                    .foregroundColor(.white)
                    .cornerRadius(12)
            }

            Spacer()
        }
        .padding()
        .navigationTitle("Expenses")
    }
}
