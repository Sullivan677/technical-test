import RxSwift
import XCTest
@testable import senior_interview_project

/// Verify the repository's caching strategy using `FakeRickAndMortyAPI`
/// (its `requested…Ids` counters).
final class DefaultCharacterRepository_Tests: BaseTestCase {
    func test_characters_secondCallServedFromCache() throws {
        // given
        let cachedCharacters = [CharacterMock.entity(id: 1, name: "Rick"), CharacterMock.entity(id: 2, name: "Morty")]
        let api = FakeRickAndMortyAPI()
        api.charactersResult = .just(cachedCharacters)
        let sut = DefaultCharacterRepository(api: api)
        sut.characters().subscribe().disposed(by: disposeBag)
        api.charactersResult = .error(APIError.network("offline"))

        // when
        var characters: [Character]?
        sut.characters()
            .subscribe(onSuccess: { characters = $0 })
            .disposed(by: disposeBag)

        // then
        XCTAssertEqual(characters?.first?.id, cachedCharacters.first?.id)
        XCTAssertEqual(characters?.last?.id, cachedCharacters.last?.id)
    }

    func test_characters_refetchesAfterTTLExpiry() throws {
        // given
        var currentDate = Date(timeIntervalSince1970: 0)
        let freshCharacters = [CharacterMock.entity(id: 3, name: "Summer"), CharacterMock.entity(id: 4, name: "Beth")]
        let api = FakeRickAndMortyAPI()
        api.charactersResult = .just([CharacterMock.entity(id: 1, name: "Rick")])
        let sut = DefaultCharacterRepository(api: api, now: { currentDate })
        sut.characters().subscribe().disposed(by: disposeBag)
        api.charactersResult = .just(freshCharacters)
        currentDate += 61

        // when
        var characters: [Character]?
        sut.characters()
            .subscribe(onSuccess: { characters = $0 })
            .disposed(by: disposeBag)

        // then
        XCTAssertEqual(characters?.first?.id, freshCharacters.first?.id)
        XCTAssertEqual(characters?.last?.id, freshCharacters.last?.id)
    }
}
