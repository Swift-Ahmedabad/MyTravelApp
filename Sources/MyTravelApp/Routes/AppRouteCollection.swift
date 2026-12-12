//
//  AppRouteCollection.swift
//  MyTravelApp
//
//  Created by Ratnesh Jain on 12/12/26.
//

import Vapor

struct AppRouteCollection: RouteCollection {
    func boot(routes: any RoutesBuilder) throws {
        routes.get("ping") { req in
            return "pong"
        }
        
        let myV2API = routes.grouped("v2")
        myV2API.get("ping") { req in
            return "what!"
        }
    }
}
