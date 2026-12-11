import Foundation

/// Domain model for a character, mapped from `CharacterEntity`.
///
/// Note `originLocationId`: it is parsed from the origin reference URL
/// (e.g. `.../api/location/20` -> `20`) and is `nil` when the origin is unknown
/// (empty URL). This drives the dependent request on the detail screen.
struct Character: Equatable, Identifiable {
    let id: Int
    let name: String
    let status: String
    let species: String
    let gender: String
    let imageURL: URL?
    let originName: String
    let originLocationId: Int?
    let episodeCount: Int

    init(entity: CharacterEntity) {
        id = entity.id
        name = entity.name
        status = entity.status
        species = entity.species
        gender = entity.gender
        imageURL = URL(string: entity.image)
        originName = entity.origin.name
        originLocationId = Character.locationId(from: entity.origin.url)
        episodeCount = entity.episode.count
    }

    /// Extracts the trailing numeric id from a resource URL.
    static func locationId(from url: String) -> Int? {
        guard let last = URL(string: url)?.lastPathComponent else { return nil }
        return Int(last)
    }

    /// Memberwise initializer, convenient for tests and previews.
    init(
        id: Int,
        name: String,
        status: String = "unknown",
        species: String = "Human",
        gender: String = "unknown",
        imageURL: URL? = nil,
        originName: String = "unknown",
        originLocationId: Int? = nil,
        episodeCount: Int = 0
    ) {
        self.id = id
        self.name = name
        self.status = status
        self.species = species
        self.gender = gender
        self.imageURL = imageURL
        self.originName = originName
        self.originLocationId = originLocationId
        self.episodeCount = episodeCount
    }
}
