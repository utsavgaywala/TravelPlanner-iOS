import Foundation

struct TripModel: Identifiable {
    let id: UUID
    let name: String
    let destination: String
    let startDate: Date
    let endDate: Date
    let budget: String
}
