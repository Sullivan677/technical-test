import RxSwift
@testable import senior_interview_project

/// Configurable fake of `RickAndMortyAPI`, injected into ViewModels under test.
///
/// Each endpoint returns `.never()` by default (so it does not complete unless
/// explicitly configured), just like the hand-written fakes in Chargemap iOS.
final class FakeRickAndMortyAPI: RickAndMortyAPI {
    var charactersResult: Single<[CharacterEntity]> = .never()
    var characterResult: (Int) -> Single<CharacterEntity> = { _ in .never() }
    var locationResult: (Int) -> Single<LocationEntity> = { _ in .never() }

    private(set) var requestedCharacterIds: [Int] = []
    private(set) var requestedLocationIds: [Int] = []

    func characters() -> Single<[CharacterEntity]> {
        charactersResult
    }

    func character(id: Int) -> Single<CharacterEntity> {
        requestedCharacterIds.append(id)
        return characterResult(id)
    }

    func location(id: Int) -> Single<LocationEntity> {
        requestedLocationIds.append(id)
        return locationResult(id)
    }
}
