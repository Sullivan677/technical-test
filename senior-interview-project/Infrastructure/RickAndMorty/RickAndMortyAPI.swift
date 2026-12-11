import Foundation
import RxSwift

/// Rick and Morty REST API endpoints used by the app (https://rickandmortyapi.com).
///
/// The protocol abstraction is what makes ViewModels testable: production code
/// injects `RickAndMortyAPIClient`, tests inject `FakeRickAndMortyAPI`. The
/// nested `typealias`es expose the endpoints as plain closures, mirroring the
/// functional dependency injection style of Chargemap iOS.
protocol RickAndMortyAPI {
    func characters() -> Single<[CharacterEntity]>
    func character(id: Int) -> Single<CharacterEntity>
    func location(id: Int) -> Single<LocationEntity>

    typealias LoadCharacters = () -> Single<[CharacterEntity]>
    typealias LoadCharacter = (Int) -> Single<CharacterEntity>
    typealias LoadLocation = (Int) -> Single<LocationEntity>
}
