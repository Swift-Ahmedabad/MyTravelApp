//
//  CountryMO.swift
//  MyTravelApp
//
//  Created by Ratnesh Jain on 12/12/26.
//

import Vapor
import Fluent

final class CountryMO: Content, Model, @unchecked Sendable {
    static let schema: String = "countries"
    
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
    
    @Children(for: \CityMO.$country)
    var cities: [CityMO]
    
    init(id: IDValue = .init(), name: String, isEnabled: Bool = true) {
        self.id = id
        self.name = name
        self.isEnabled = isEnabled
    }
    
    init() {}
}

struct CountryMigration: AsyncMigration {
    func prepare(on database: any FluentKit.Database) async throws {
        try await database.schema(CountryMO.schema)
            .id()
            .field("name", .string, .required)
            .create()
    }
    
    func revert(on database: any Database) async throws {
        try await database.schema(CountryMO.schema).delete()
    }
}

struct CountryFieldIsEnabledMigration: AsyncMigration {
    func prepare(on database: any Database) async throws {
        try await database.schema(CountryMO.schema)
            .field("isEnabled", .bool)
            .update()
        
        try await database.schema(CountryMO.schema)
            .field("created", .datetime)
            .update()
        
        try await database.schema(CountryMO.schema)
            .field("modified", .datetime)
            .update()
        
        try await database.schema(CountryMO.schema)
            .field("deleted", .datetime)
            .update()
    }
    
    func revert(on database: any Database) async throws {
        
    }
}

struct CountriesList: AsyncMigration {
    func prepare(on database: any Database) async throws {
        let japan = CountryMO(name: "Japan")
        let vietnam = CountryMO(name: "Vietnam")
        let india = CountryMO(name: "India")
        let southKorea = CountryMO(name: "South Korea")
        
        try await japan.create(on: database)
        try await [vietnam, india, southKorea].create(on: database)
    }
    
    func revert(on database: any Database) async throws {
        
    }
}
