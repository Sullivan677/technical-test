import Foundation

/// Raw representation of a location as returned by `GET /api/location/{id}`.
struct LocationEntity: Decodable, Equatable {
    let id: Int
    let name: String
    let type: String
    let dimension: String
    let residents: [String]
}
