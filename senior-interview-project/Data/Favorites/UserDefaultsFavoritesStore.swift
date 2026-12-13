import RxRelay
import RxSwift
import Foundation

final class UserDefaultsFavoritesStore: FavoritesStore {
    private let defaults: UserDefaults
    private let relay: BehaviorRelay<Set<Int>>

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        self.relay = BehaviorRelay(value: Set(defaults.array(forKey: "favoriteCharacterIds") as? [Int] ?? []))
    }

    var favorites: Observable<Set<Int>> {
        relay.asObservable()
    }

    func toggle(_ id: Int) {
        var ids = relay.value

        if ids.contains(id) {
            ids.remove(id)
        } else {
            ids.insert(id)
        }
        defaults.set(Array(ids), forKey: "favoriteCharacterIds")
        relay.accept(ids)
    }

    func contains(_ id: Int) -> Bool {
        relay.value.contains(id)
    }
}
