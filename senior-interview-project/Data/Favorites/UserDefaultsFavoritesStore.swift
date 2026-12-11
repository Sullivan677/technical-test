import RxRelay
import RxSwift
import Foundation

/// Persistent `FavoritesStore` backed by `UserDefaults`.
///
/// ⚠️ TO COMPLETE — CANDIDATE ⚠️
///
/// A neutral version is provided (empty set, no-op `toggle`) so the app compiles
/// and runs. The candidate implements persistence and reactive emission (Step 5).
final class UserDefaultsFavoritesStore: FavoritesStore {
    private let defaults: UserDefaults
    private let relay: BehaviorRelay<Set<Int>>

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        // ⚠️ TODO (candidate) — Step 5: initialise from the persisted values.
        self.relay = BehaviorRelay(value: [])
    }

    var favorites: Observable<Set<Int>> {
        relay.asObservable()
    }

    func toggle(_ id: Int) {
        // ⚠️ TODO (candidate) — Step 5: add/remove the id, persist, then emit.
    }

    func contains(_ id: Int) -> Bool {
        relay.value.contains(id)
    }
}
