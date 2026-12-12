//
//  File.swift
//  MyTravelApp
//
//  Created by Ratnesh Jain on 12/12/26.
//

import Foundation
import Vapor
import FluentSQLiteDriver

func configure(_ app: Application) async throws {
    app.databases.use(.sqlite(.file("MyTravelApp.sqlite")), as: .sqlite)
    
    try await configureMigrations(app: app)
    
    try app.routes.register(collection: AppRouteCollection())
    try app.routes.register(collection: CitiesRouteCollection())
    
    app.get("countries") { request in
        return [CountryMO(name: "India"), CountryMO(name: "Japan"), CountryMO(name: "UAE")]
    }
    
    try await app.autoMigrate()
}

private func configureMigrations(app: Application) async throws {
    // 2026-12-12
    app.migrations.add(CountryMigration())
    app.migrations.add(CountryFieldIsEnabledMigration())
    
    // 2027-01-02
    app.migrations.add(CityMOMigration())
    app.migrations.add(TripMOMigration())
    app.migrations.add(CityMOTripsMigration())
    app.migrations.add(CountriesList())
    app.migrations.add(CitiesList())
}


