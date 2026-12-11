import RxSwift

/// Stores favorite characters and exposes their changes reactively, so that
/// several screens share the same state (list ↔ detail).
protocol FavoritesStore {
    /// Current set of favorite ids, emitted on every change.
    var favorites: Observable<Set<Int>> { get }

    func toggle(_ id: Int)
    func contains(_ id: Int) -> Bool
}
