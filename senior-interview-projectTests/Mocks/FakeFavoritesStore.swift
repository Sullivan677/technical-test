import RxRelay
import RxSwift
@testable import senior_interview_project

/// In-memory `FavoritesStore` fake with a controllable initial state.
final class FakeFavoritesStore: FavoritesStore {
    private let relay: BehaviorRelay<Set<Int>>
    private(set) var toggled: [Int] = []

    init(initial: Set<Int> = []) {
        relay = BehaviorRelay(value: initial)
    }

    var favorites: Observable<Set<Int>> {
        relay.asObservable()
    }

    func toggle(_ id: Int) {
        toggled.append(id)
        var value = relay.value
        if value.contains(id) {
            value.remove(id)
        } else {
            value.insert(id)
        }
        relay.accept(value)
    }

    func contains(_ id: Int) -> Bool {
        relay.value.contains(id)
    }
}
