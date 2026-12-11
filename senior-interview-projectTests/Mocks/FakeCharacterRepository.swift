import RxSwift
@testable import senior_interview_project

/// Configurable fake of `CharacterRepository`, injected into ViewModels under test.
final class FakeCharacterRepository: CharacterRepository {
    var charactersResult: Single<[Character]> = .never()
    var characterResult: (Int) -> Single<Character> = { _ in .never() }
    var locationResult: (Int) -> Single<LocationInfo> = { _ in .never() }

    private(set) var requestedCharacterIds: [Int] = []
    private(set) var requestedLocationIds: [Int] = []

    func characters() -> Single<[Character]> {
        charactersResult
    }

    func character(id: Int) -> Single<Character> {
        requestedCharacterIds.append(id)
        return characterResult(id)
    }

    func location(id: Int) -> Single<LocationInfo> {
        requestedLocationIds.append(id)
        return locationResult(id)
    }
}
