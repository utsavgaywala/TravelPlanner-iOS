import SwiftUI
import CoreData

struct HomeView: View {
    @Environment(\.managedObjectContext) private var context
    @StateObject private var vm: TripViewModel

    init(context: NSManagedObjectContext) {
        _vm = StateObject(wrappedValue: TripViewModel(context: context))
    }

    @State private var showAddTrip = false

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {

                Button("Add Trip") {
                    showAddTrip = true
                }

                ForEach(vm.trips) { trip in
                    TripCardView(trip: trip)   // ✅ FIXED
                }
            }
            .padding()
        }
        .sheet(isPresented: $showAddTrip) {
            AddTripView(vm: vm)
        }
    }
}
