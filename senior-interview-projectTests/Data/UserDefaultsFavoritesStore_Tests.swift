import RxSwift
import XCTest
@testable import senior_interview_project

final class UserDefaultsFavoritesStore_Tests: BaseTestCase {
    func test_toggle_addsThenRemovesFavorite() throws {
        // given
        let defaults = UserDefaults(suiteName: #function)!
        defaults.removePersistentDomain(forName: #function)

        // when - then
        let sut = UserDefaultsFavoritesStore(defaults: defaults)

        sut.toggle(1)
        XCTAssertTrue(sut.contains(1))

        sut.toggle(1)
        XCTAssertFalse(sut.contains(1))
    }

    func test_favorites_persistAcrossInstances() throws {
        // given
        let defaults = UserDefaults(suiteName: #function)!
        defaults.removePersistentDomain(forName: #function)
        UserDefaultsFavoritesStore(defaults: defaults).toggle(1)

        // when
        let sut = UserDefaultsFavoritesStore(defaults: defaults)

        // then
        XCTAssertTrue(sut.contains(1))
    }

    func test_favorites_emitsOnChange() throws {
        // given
        let defaults = UserDefaults(suiteName: #function)!
        defaults.removePersistentDomain(forName: #function)
        let sut = UserDefaultsFavoritesStore(defaults: defaults)
        var emissions: [Set<Int>] = []
        sut.favorites
            .subscribe(onNext: { emissions.append($0) })
            .disposed(by: disposeBag)

        // when
        sut.toggle(1)
        sut.toggle(2)

        // then
        XCTAssertEqual(emissions, [[], [1], [1, 2]])
    }
}
