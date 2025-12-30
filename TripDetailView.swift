import SwiftUI

struct TripDetailView: View {
    let trip: TripModel

    var body: some View {
        VStack(spacing: 20) {

            VStack(spacing: 8) {
                Text(trip.name)
                    .font(.largeTitle)
                    .bold()

                Text(trip.destination)
                    .foregroundColor(.secondary)

                Text(
                    "\(trip.startDate.formatted(date: .abbreviated, time: .omitted)) - " +
                    "\(trip.endDate.formatted(date: .abbreviated, time: .omitted))"
                )
                .font(.subheadline)
            }

            Divider()

            NavigationLink {
                ExpenseView(trip: trip)
            } label: {
                FeatureCard(
                    title: "Expenses",
                    icon: "creditcard.fill",
                    color: .blue
                )
            }

            NavigationLink {
                ItineraryView(trip: trip)
            } label: {
                FeatureCard(
                    title: "Itinerary",
                    icon: "list.bullet.rectangle",
                    color: .green
                )
            }

            Spacer()
        }
        .padding()
        .navigationTitle("Trip Details")
    }
}
