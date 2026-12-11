import Foundation

/// Domain model for a location, mapped from `LocationEntity`.
struct LocationInfo: Equatable, Identifiable {
    let id: Int
    let name: String
    let type: String
    let dimension: String
    let residentCount: Int

    init(entity: LocationEntity) {
        id = entity.id
        name = entity.name
        type = entity.type
        dimension = entity.dimension
        residentCount = entity.residents.count
    }

    init(
        id: Int,
        name: String,
        type: String = "unknown",
        dimension: String = "unknown",
        residentCount: Int = 0
    ) {
        self.id = id
        self.name = name
        self.type = type
        self.dimension = dimension
        self.residentCount = residentCount
    }
}
