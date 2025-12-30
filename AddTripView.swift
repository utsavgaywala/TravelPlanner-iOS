import SwiftUI

struct AddTripView: View {
    @ObservedObject var vm: TripViewModel
    @Environment(\.dismiss) var dismiss

    @State private var name = ""
    @State private var destination = ""
    @State private var startDate = Date()
    @State private var endDate = Date()
    @State private var budget = ""

    var body: some View {
        NavigationView {
            Form {
                Section("Trip Info") {
                    TextField("Trip Name", text: $name)
                    TextField("Destination", text: $destination)
                }

                Section("Dates") {
                    DatePicker("Start Date", selection: $startDate)
                    DatePicker("End Date", selection: $endDate)
                }

                Section("Budget") {
                    TextField("Budget", text: $budget)
                        .keyboardType(.numberPad)
                }
            }
            .navigationTitle("Add Trip")
            .toolbar {
                Button("Save") {
                    vm.addTrip(
                        name: name,
                        destination: destination,
                        startDate: startDate,
                        endDate: endDate,
                        budget: budget
                    )
                    dismiss()
                }
            }
        }
    }
}
