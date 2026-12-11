import Foundation
@testable import senior_interview_project

/// Builders for location test data.
enum LocationMock {
    static func entity(
        id: Int = 1,
        name: String = "Earth (C-137)",
        type: String = "Planet",
        dimension: String = "Dimension C-137",
        residentCount: Int = 27
    ) -> LocationEntity {
        LocationEntity(
            id: id,
            name: name,
            type: type,
            dimension: dimension,
            residents: (0..<residentCount).map { "https://rickandmortyapi.com/api/character/\($0 + 1)" }
        )
    }

    static func model(
        id: Int = 1,
        name: String = "Earth (C-137)"
    ) -> LocationInfo {
        LocationInfo(id: id, name: name)
    }

    static let earth = LocationInfo(
        id: 20,
        name: "Earth (C-137)",
        type: "Planet",
        dimension: "Dimension C-137",
        residentCount: 27
    )
}
