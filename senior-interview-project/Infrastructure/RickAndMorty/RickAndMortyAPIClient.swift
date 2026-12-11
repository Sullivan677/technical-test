import Foundation
import RxSwift

/// Concrete `RickAndMortyAPI` hitting https://rickandmortyapi.com/api (no auth).
final class RickAndMortyAPIClient: RickAndMortyAPI {
    private let client: HTTPClient
    private let baseURL: URL

    init(
        client: HTTPClient,
        baseURL: URL = URL(string: "https://rickandmortyapi.com/api")!
    ) {
        self.client = client
        self.baseURL = baseURL
    }

    func characters() -> Single<[CharacterEntity]> {
        client
            .get(baseURL.appendingPathComponent("character"))
            .map { (page: CharactersPageEntity) in page.results }
    }

    func character(id: Int) -> Single<CharacterEntity> {
        client.get(baseURL.appendingPathComponent("character").appendingPathComponent("\(id)"))
    }

    func location(id: Int) -> Single<LocationEntity> {
        client.get(baseURL.appendingPathComponent("location").appendingPathComponent("\(id)"))
    }
}
