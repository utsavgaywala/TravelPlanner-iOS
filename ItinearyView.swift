import SwiftUI

struct ItineraryView: View {
    let trip: TripModel

    @State private var day = ""
    @State private var plan = ""

    var body: some View {
        VStack(spacing: 20) {

            Text("Itinerary")
                .font(.largeTitle)
                .bold()

            Text("Trip: \(trip.name)")
                .foregroundColor(.secondary)

            TextField("Day (e.g. Day 1)", text: $day)
                .textFieldStyle(.roundedBorder)

            TextField("Plan", text: $plan)
                .textFieldStyle(.roundedBorder)

            Button {
                // Core Data itinerary logic later
            } label: {
                Label("Add Plan", systemImage: "plus.circle.fill")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.black)
                    .foregroundColor(.white)
                    .cornerRadius(12)
            }

            Spacer()
        }
        .padding()
        .navigationTitle("Itinerary")
    }
}
