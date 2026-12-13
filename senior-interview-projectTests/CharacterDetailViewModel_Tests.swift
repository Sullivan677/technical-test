import RxSwift
import XCTest
import Combine

@testable import senior_interview_project

@MainActor
final class CharacterDetailViewModel_Tests: BaseTestCase {
    private var cancellables = Set<AnyCancellable>()
    private var receivedState: LoadingState<CharacterDetailViewModel.Content>?

    // MARK: Helpers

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

    private func observeFinalState(sut: CharacterDetailViewModel) {
        let expectation = safeExpectation("final state published")
        sut.$state
            .sink { [weak self] state in
                switch state {
                case .loaded, .failed:
                    self?.receivedState = state
                    expectation.fulfill()
                case .idle, .loading:
                    break
                }
            }
            .store(in: &cancellables)
    }
    
    // MARK: Lifecycle

    func test_onAppear_success_publishesLoadedStateWithCharacterAndOrigin() {
        // given
        let repository = FakeCharacterRepository()
        repository.characterResult = { _ in .just(CharacterMock.rick) }
        repository.locationResult = { _ in .just(LocationMock.earth) }
        let sut = makeSUT(characterId: 1, repository: repository)
        observeFinalState(sut: sut)

        // when
        sut.onAppear()
        waitForSafeExpectations()

        // then
        guard case .loaded(let content) = receivedState else {
            return XCTFail("Expected .loaded, got \(String(describing: receivedState))")
        }
        XCTAssertEqual(content.character, CharacterMock.rick)
        XCTAssertEqual(content.location, LocationMock.earth)
        XCTAssertEqual(repository.requestedCharacterIds, [1])
    }

    func test_onAppear_requestsLocationUsingOriginLocationId() {
        // given
        let repository = FakeCharacterRepository()
        repository.characterResult = { _ in .just(CharacterMock.rick) }
        repository.locationResult = { _ in .just(LocationMock.earth) }
        let sut = makeSUT(characterId: 1, repository: repository)
        observeFinalState(sut: sut)

        // when
        sut.onAppear()
        waitForSafeExpectations()

        // then
        XCTAssertEqual(repository.requestedLocationIds, [CharacterMock.rick.originLocationId])
    }

    func test_onAppear_characterFailure_publishesFailedState() {
        // given
        let repository = FakeCharacterRepository()
        repository.characterResult = { _ in .error(APIError.network("offline")) }
        let sut = makeSUT(repository: repository)
        observeFinalState(sut: sut)

        // when
        sut.onAppear()
        waitForSafeExpectations()

        // then
        XCTAssertEqual(receivedState, .failed(APIError.network("offline").message))
        XCTAssertTrue(repository.requestedLocationIds.isEmpty)
    }

    func test_onAppear_unknownOrigin_loadsCharacterWithoutLocation() {
        // given
        let characterWithUnknownOrigin = CharacterMock.model(id: 2, name: "Mystery", originLocationId: nil)
        let repository = FakeCharacterRepository()
        repository.characterResult = { _ in .just(characterWithUnknownOrigin) }
        let sut = makeSUT(characterId: 2, repository: repository)
        observeFinalState(sut: sut)

        // when
        sut.onAppear()
        waitForSafeExpectations()

        // then
        guard case .loaded(let content) = receivedState else {
            return XCTFail("Expected .loaded, got \(String(describing: receivedState))")
        }
        XCTAssertEqual(content.character, characterWithUnknownOrigin)
        XCTAssertNil(content.location)
        XCTAssertTrue(repository.requestedLocationIds.isEmpty)
    }
    
    // MARK: Actions

    func test_toggleFavorite_unfavoritedCharacter_favorited() {
        // given
        let favoritesStore = FakeFavoritesStore(initial: [])
        let sut = makeSUT(
            characterId: 1,
            repository: FakeCharacterRepository(),
            favorites: favoritesStore.favorites,
            toggleFavorite: favoritesStore.toggle
        )

        // when
        sut.toggleFavorite()

        // then
        XCTAssertTrue(favoritesStore.contains(1))
    }

    func test_toggleFavorite_favoritedCharacter_unfavorited() {
        // given
        let favoritesStore = FakeFavoritesStore(initial: [1])
        let sut = makeSUT(
            characterId: 1,
            repository: FakeCharacterRepository(),
            favorites: favoritesStore.favorites,
            toggleFavorite: favoritesStore.toggle
        )

        // when
        sut.toggleFavorite()

        // then
        XCTAssertFalse(favoritesStore.contains(1))
    }
}
