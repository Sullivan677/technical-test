import RxSwift
import XCTest
@testable import senior_interview_project

/// ⚠️ TEST SUITE TO COMPLETE — CANDIDATE (Step 6) ⚠️
///
/// Write the unit tests for `CharacterDetailViewModel`. The scaffolding — injected
/// fake, `makeSUT`, `SafeExpectation` — is provided and mirrors
/// `CharactersListViewModel_Tests`.
@MainActor
final class CharacterDetailViewModel_Tests: BaseTestCase {

    private func makeSUT(
        characterId: Int = 1,
        repository: FakeCharacterRepository,
        favorites: Observable<Set<Int>> = .just([]),
        toggleFavorite: @escaping (Int) -> Void = { _ in }
    ) -> CharacterDetailViewModel {
        CharacterDetailViewModel(
            characterId: characterId,
            dependencies: .init(
                loadCharacter: repository.character(id:),
                loadLocation: repository.location(id:),
                favorites: favorites,
                toggleFavorite: toggleFavorite
            )
        )
    }

    func test_load_success_publishesLoadedStateWithCharacterAndOrigin() throws {
        throw XCTSkip("To be implemented by the candidate.")
    }

    func test_load_requestsLocationUsingOriginLocationId() throws {
        throw XCTSkip("To be implemented by the candidate.")
    }

    func test_load_characterFailure_publishesFailedState() throws {
        throw XCTSkip("To be implemented by the candidate.")
    }

    func test_load_unknownOrigin_loadsCharacterWithoutLocation() throws {
        throw XCTSkip("To be implemented by the candidate.")
    }
}
