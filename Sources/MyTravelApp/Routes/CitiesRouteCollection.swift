//
//  CitiesRouteCollection.swift
//  MyTravelApp
//
//  Created by Ratnesh Jain on 12/12/26.
//

import Vapor
import Fluent

struct CitiesRouteCollection: RouteCollection {
    func boot(routes: any RoutesBuilder) throws {
        routes.get("cities") { req in
            #if DEBUG
            req.logger.debug("Someone is trying to fetch the list of cities")
            #endif
            
            let db = req.db(.sqlite)
            
            let cities = try await CityMO.query(on: db)
                .sort(\.$name, .ascending)
                .paginate(for: req)
                
            return cities.map({ CityDTO(from: $0) })
        }
        /*
        routes.put("city") { req in
            let input = req.content.decode(CityDTO.self)
            let country = req.query.get(at: "country") as! String
            
            guard let country = CountryMO.query(on: req.db(.sqlite))
                .filter(\.$name == country)
                .first() else {
                throw Abort(.notFound, reason: "This country was not found")
            }
            
            let newCity = CityMO(id: input.id, name: input.name)
            
            try await country.$cities.create([newCity], on: req.db(.sqlite))
            
            return Response(status: .created)
        }
        */
    }
}

// MARK: - DTO
struct CityDTO: Content {
    let id: UUID
    let name: String
    
    init(id: UUID, name: String) {
        self.id = id
        self.name = name
    }
    
    init(from city: CityMO) {
        self.init(id: city.id!, name: city.name)
    }
}
