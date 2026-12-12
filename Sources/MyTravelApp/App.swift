
import Foundation
import Fluent
import FluentSQLiteDriver
import Vapor

@main
struct MyTravelApp {
    static func main() async throws {
        let app = try await Application.make()
        try await configure(app)
        try await app.execute()
    }
}
