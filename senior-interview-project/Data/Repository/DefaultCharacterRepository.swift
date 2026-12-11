import RxSwift

/// Default `CharacterRepository` implementation.
///
/// Provided and working: it calls the API then maps `Entity` values to domain
/// models. The **cache** is not wired yet — that is the candidate's job
/// (Step 4). As it stands, every access re-fetches from the network.
final class DefaultCharacterRepository: CharacterRepository {
    private let api: RickAndMortyAPI

    // Caches available for the integration (Step 4). Unused for now.
    private let charactersCache = TTLMemoryCache<String, [Character]>(ttl: 60)
    private let characterCache = TTLMemoryCache<Int, Character>(ttl: 60)
    private let locationCache = TTLMemoryCache<Int, LocationInfo>(ttl: 300)

    init(api: RickAndMortyAPI) {
        self.api = api
    }

    func characters() -> Single<[Character]> {
        // ⚠️ TODO (candidate) — Step 4: serve from `charactersCache` if present,
        // otherwise call the API and populate the cache.
        api.characters().map { $0.map(Character.init(entity:)) }
    }

    func character(id: Int) -> Single<Character> {
        // ⚠️ TODO (candidate) — Step 4: cache by `id` (characterCache).
        api.character(id: id).map(Character.init(entity:))
    }

    func location(id: Int) -> Single<LocationInfo> {
        // ⚠️ TODO (candidate) — Step 4: cache by `id` (locationCache).
        api.location(id: id).map(LocationInfo.init(entity:))
    }
}
