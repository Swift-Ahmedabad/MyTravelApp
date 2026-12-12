//
//  TripMO.swift
//  MyTravelApp
//
//  Created by Ratnesh Jain on 12/12/26.
//

import Vapor
import Fluent

final class TripMO: Model, Content, @unchecked Sendable {
    static let schema: String = "trips"
    
    typealias IDValue = UUID
    
    @ID
    var id: IDValue?
    
    @Field(key: "sponsor")
    var sponsor: String?
    
    @Timestamp(key: "startDate", on: .none)
    var startDate: Date?
    
    @Timestamp(key: "endDate", on: .none)
    var endDate: Date?
    
    @Field(key: "pax")
    var pax: UInt
    
    @Children(for: \CityMO.$trip)
    var cities: [CityMO]
    
    @Timestamp(key: "created", on: .create)
    var created: Date?
    
    @Timestamp(key: "modified", on: .update)
    var modified: Date?
    
    @Timestamp(key: "deleted", on: .delete)
    var deleted: Date?
    
    init() { }
    
    init(id: IDValue? = .init(), sponsor: String, startDate: Date, endDate: Date, pax: UInt, cities: [CityMO]) {
        self.id = id
        self.sponsor = sponsor
        self.startDate = startDate
        self.endDate = endDate
        self.pax = pax
        self.cities = cities
        self.created = created
        self.modified = modified
        self.deleted = deleted
    }
}

struct TripMOMigration: AsyncMigration {
    func prepare(on database: any Database) async throws {
        try await database.schema(TripMO.schema)
            .id()
            .field("sponsor", .string, .required)
            .field("startDate", .datetime)
            .field("endDate", .datetime)
            .field("pax", .uint8)
            .field("created", .datetime)
            .field("modified", .datetime)
            .field("deleted", .datetime)
            .create()
    }
    
    func revert(on database: any Database) async throws {
        try await database.schema(TripMO.schema).delete()
    }
}
