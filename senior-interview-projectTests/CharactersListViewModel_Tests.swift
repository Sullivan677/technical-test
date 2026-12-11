import RxSwift
import XCTest
@testable import senior_interview_project

/// Reference test suite for the (already implemented) characters list.
///
/// It illustrates the testing conventions the candidate is expected to follow:
/// `given / when / then`, a fake injected via the `Dependencies` struct, and
/// `SafeExpectation` for asynchronous assertions.
final class CharactersListViewModel_Tests: BaseTestCase {

    private func makeSUT(
        repository: FakeCharacterRepository,
        favorites: Observable<Set<Int>> = .just([]),
        didSelect: @escaping (Character) -> Void = { _ in }
    ) -> CharactersListViewModel {
        CharactersListViewModel(dependencies: .init(
            loadCharacters: repository.characters,
            loadImage: { _ in .never() },
            favorites: favorites,
            didSelect: didSelect
        ))
    }

    func test_load_success_publishesCells() {
        // given
        let repository = FakeCharacterRepository()
        repository.charactersResult = .just([
            CharacterMock.model(id: 1, name: "Rick"),
            CharacterMock.model(id: 2, name: "Morty")
        ])
        let sut = makeSUT(repository: repository)

        // when
        let expectation = safeExpectation("cells emitted")
        var received: [CharacterCellViewModel] = []
        sut.cells
            .filter { !$0.isEmpty } // ignore the initial empty value
            .subscribe(onNext: {
                received = $0
                expectation.fulfill()
            })
            .disposed(by: disposeBag)
        sut.load()
        waitForSafeExpectations()

        // then
        XCTAssertEqual(received.count, 2)
        XCTAssertEqual(received.first?.name, "Rick")
        XCTAssertEqual(received.last?.name, "Morty")
    }

    func test_load_failure_publishesErrorMessage() {
        // given
        let repository = FakeCharacterRepository()
        repository.charactersResult = .error(APIError.network("boom"))
        let sut = makeSUT(repository: repository)

        // when
        let expectation = safeExpectation("error emitted")
        var message: String?
        sut.errorMessage
            .subscribe(onNext: {
                guard let value = $0 else { return }
                message = value
                expectation.fulfill()
            })
            .disposed(by: disposeBag)
        sut.load()
        waitForSafeExpectations()

        // then
        XCTAssertEqual(message, APIError.network("boom").message)
    }

    func test_load_togglesLoadingFlag() {
        // given
        let repository = FakeCharacterRepository()
        repository.charactersResult = .just([CharacterMock.model()])
        let sut = makeSUT(repository: repository)

        // when
        let expectation = safeExpectation("loading toggled back to false")
        var states: [Bool] = []
        sut.isLoading
            .subscribe(onNext: {
                states.append($0)
                if states.count >= 3 { expectation.fulfill() }
            })
            .disposed(by: disposeBag)
        sut.load()
        waitForSafeExpectations()

        // then: initial false -> true (loading) -> false (done)
        XCTAssertEqual(states, [false, true, false])
    }

    func test_select_forwardsCorrectCharacterToDidSelect() {
        // given
        let repository = FakeCharacterRepository()
        repository.charactersResult = .just([
            CharacterMock.model(id: 1, name: "Rick"),
            CharacterMock.model(id: 2, name: "Morty")
        ])
        var selected: Character?
        let sut = makeSUT(repository: repository, didSelect: { selected = $0 })

        let expectation = safeExpectation("cells loaded")
        sut.cells
            .filter { !$0.isEmpty }
            .subscribe(onNext: { _ in expectation.fulfill() })
            .disposed(by: disposeBag)
        sut.load()
        waitForSafeExpectations()

        // when
        sut.select(at: 1)

        // then
        XCTAssertEqual(selected?.id, 2)
        XCTAssertEqual(selected?.name, "Morty")
    }

    func test_select_outOfBounds_doesNothing() {
        // given
        let repository = FakeCharacterRepository()
        var selected: Character?
        let sut = makeSUT(repository: repository, didSelect: { selected = $0 })

        // when
        sut.select(at: 99)

        // then
        XCTAssertNil(selected)
    }
}
