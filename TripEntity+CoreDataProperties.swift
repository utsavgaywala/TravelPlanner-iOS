//
//  TripEntity+CoreDataProperties.swift
//  TravelPlanner
//
//  Created by BMIIT on 16/12/25.
//
//

import Foundation
import CoreData


extension TripEntity {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<TripEntity> {
        return NSFetchRequest<TripEntity>(entityName: "TripEntity")
    }

    @NSManaged public var id: UUID?
    @NSManaged public var name: String?
    @NSManaged public var destination: String?
    @NSManaged public var budget: String?
    @NSManaged public var startDate: Date?
    @NSManaged public var endDate: Date?

}

extension TripEntity : Identifiable {

}
