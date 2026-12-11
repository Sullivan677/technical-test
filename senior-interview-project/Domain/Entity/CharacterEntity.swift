import Foundation

/// Wrapper returned by `GET /api/character` (paginated list).
struct CharactersPageEntity: Decodable, Equatable {
    let info: Info
    let results: [CharacterEntity]

    struct Info: Decodable, Equatable {
        let count: Int
        let pages: Int
        let next: String?
        let prev: String?
    }
}

/// Raw representation of a character as returned by the Rick and Morty API.
struct CharacterEntity: Decodable, Equatable {
    let id: Int
    let name: String
    let status: String
    let species: String
    let type: String
    let gender: String
    let image: String
    let origin: Reference
    let location: Reference
    let episode: [String]

    /// A named reference to another resource (origin/location), with a URL that
    /// may be empty when unknown.
    struct Reference: Decodable, Equatable {
        let name: String
        let url: String
    }
}
