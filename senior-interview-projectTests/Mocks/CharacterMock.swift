import Foundation
@testable import senior_interview_project

/// Builders for character test data.
enum CharacterMock {
    static func entity(
        id: Int = 1,
        name: String = "Rick Sanchez",
        status: String = "Alive",
        species: String = "Human",
        gender: String = "Male",
        image: String = "https://rickandmortyapi.com/api/character/avatar/1.jpeg",
        originName: String = "Earth (C-137)",
        originURL: String = "https://rickandmortyapi.com/api/location/1",
        episodeCount: Int = 3
    ) -> CharacterEntity {
        CharacterEntity(
            id: id,
            name: name,
            status: status,
            species: species,
            type: "",
            gender: gender,
            image: image,
            origin: CharacterEntity.Reference(name: originName, url: originURL),
            location: CharacterEntity.Reference(name: "Citadel of Ricks", url: "https://rickandmortyapi.com/api/location/3"),
            episode: (0..<episodeCount).map { "https://rickandmortyapi.com/api/episode/\($0 + 1)" }
        )
    }

    static func model(
        id: Int = 1,
        name: String = "Rick Sanchez",
        status: String = "Alive",
        originLocationId: Int? = 1
    ) -> Character {
        Character(id: id, name: name, status: status, originLocationId: originLocationId)
    }
    
    static let rick = Character(
        id: 1,
        name: "Rick Sanchez",
        status: "Alive",
        species: "Human",
        gender: "Male",
        imageURL: URL(string: "https://rickandmortyapi.com/api/character/avatar/1.jpeg"),
        originName: "Earth (C-137)",
        originLocationId: 20,
        episodeCount: 51
    )
}
