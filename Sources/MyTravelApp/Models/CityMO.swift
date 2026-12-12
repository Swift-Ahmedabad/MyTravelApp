//
//  CityMO.swift
//  MyTravelApp
//
//  Created by Ratnesh Jain on 12/12/26.
//

import Vapor
import Fluent

final class CityMO: Content, Model, @unchecked Sendable {
    static let schema: String = "cities"
    
    typealias IDValue = UUID
    
    @ID
    var id: IDValue?
    
    @Field(key: "name")
    var name: String
    
    @Field(key: "isEnabled")
    var isEnabled: Bool
    
    @Timestamp(key: "created", on: .create)
    var created: Date?
    
    @Timestamp(key: "modified", on: .update)
    var modified: Date?
    
    @Timestamp(key: "deleted", on: .delete)
    var deleted: Date?
    
    @Parent(key: "countryID")
    var country: CountryMO
    
    @OptionalParent(key: "tripIDs")
    var trip: TripMO?
    
    init(id: IDValue = .init(), name: String, isEnabled: Bool = true) {
        self.id = id
        self.name = name
        self.isEnabled = isEnabled
    }
    
    init() {}
}

struct CityMOMigration: AsyncMigration {
    func prepare(on database: any Database) async throws {
        try await database.schema(CityMO.schema)
            .id()
            .field("name", .string, .required)
            .field("isEnabled", .bool)
            .field("created", .datetime)
            .field("modified", .datetime)
            .field("deleted", .datetime)
            .field("countryID", .uuid, .required, .references("countries", "id"))
            .create()
    }
    
    func revert(on database: any Database) async throws {
        try await database.schema(CityMO.schema).delete()
    }
}

struct CityMOTripsMigration: AsyncMigration {
    func prepare(on database: any Database) async throws {
        try await database.schema(CityMO.schema)
            .field("tripIDs", .array(of: .uuid), .references("trips", "id"))
            .update()
    }
    
    func revert(on database: any Database) async throws {
        
    }
}

struct CitiesList: AsyncMigration {
    func prepare(on database: any Database) async throws {
        if let japan = try await CountryMO.query(on: database)
            .filter(\.$name == "Japan")
            .first()  {
            let tokyo = CityMO(name: "Tokyo")
            let osaka = CityMO(name: "Osaka")
            
            try await japan.$cities.create([tokyo, osaka], on: database)
        }
    }
    
    func revert(on database: any Database) async throws {
        
    }
}
