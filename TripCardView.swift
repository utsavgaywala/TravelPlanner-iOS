import SwiftUI

struct TripCardView: View {
    let trip: TripModel

    var body: some View {
        NavigationLink {
            TripDetailView(trip: trip)
        } label: {
            VStack(alignment: .leading, spacing: 8) {

                Text(trip.name)
                    .font(.headline)

                Text(trip.destination)
                    .foregroundColor(.secondary)

                Text("Budget: ₹\(trip.budget)")
                    .font(.subheadline)
            }
            .padding()
            .background(Color(.systemGray6))
            .cornerRadius(16)
        }
        .buttonStyle(.plain)
    }
}
