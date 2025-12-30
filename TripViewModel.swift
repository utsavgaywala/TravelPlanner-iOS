import CoreData

class TripViewModel: ObservableObject {

    private let context: NSManagedObjectContext
    @Published var trips: [TripModel] = []

    init(context: NSManagedObjectContext) {
        self.context = context
        fetchTrips()
    }

    func fetchTrips() {
        let request: NSFetchRequest<TripEntity> = TripEntity.fetchRequest()

        do {
            let result = try context.fetch(request)
            trips = result.map {
                TripModel(
                    id: $0.id ?? UUID(),
                    name: $0.name ?? "",
                    destination: $0.destination ?? "",
                    startDate: $0.startDate ?? Date(),
                    endDate: $0.endDate ?? Date(),
                    budget: $0.budget ?? ""
                )
            }
        } catch {
            print("Fetch error:", error)
        }
    }

    func addTrip(name: String,
                 destination: String,
                 startDate: Date,
                 endDate: Date,
                 budget: String) {

        let trip = TripEntity(context: context)
        trip.id = UUID()
        trip.name = name
        trip.destination = destination
        trip.startDate = startDate
        trip.endDate = endDate
        trip.budget = budget

        save()
    }

    func save() {
        do {
            try context.save()
            fetchTrips()
        } catch {
            print("Save error:", error)
        }
    }
}
