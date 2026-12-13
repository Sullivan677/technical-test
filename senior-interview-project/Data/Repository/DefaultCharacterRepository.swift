import Foundation
import RxSwift

/// Default `CharacterRepository` implementation.
///
/// Provided and working: it calls the API then maps `Entity` values to domain
/// models. The **cache** is not wired yet — that is the candidate's job
/// (Step 4). As it stands, every access re-fetches from the network.
final class DefaultCharacterRepository: CharacterRepository {
    private let api: RickAndMortyAPI

    // Caches available for the integration (Step 4). Unused for now.
    private let charactersCache: TTLMemoryCache<String, [Character]>
    private let characterCache: TTLMemoryCache<Int, Character>
    private let locationCache: TTLMemoryCache<Int, LocationInfo>

    init(
        api: RickAndMortyAPI,
        now: @escaping () -> Date = { Date() }
    ) {
        self.api = api
        charactersCache = TTLMemoryCache(ttl: 60, now: now)
        characterCache = TTLMemoryCache(ttl: 60, now: now)
        locationCache = TTLMemoryCache(ttl: 300, now: now)
    }

    func characters() -> Single<[Character]> {
        if let cached = charactersCache.value(forKey: "characters") {
            return .just(cached)
        }
        return api.characters()
            .map { $0.map(Character.init(entity:)) }
            .do(onSuccess: { [charactersCache] in charactersCache.insert($0, forKey: "characters") })
    }

    func character(id: Int) -> Single<Character> {
        if let cached = characterCache.value(forKey: id) {
            return .just(cached)
        }
        return api.character(id: id)
            .map(Character.init(entity:))
            .do(onSuccess: { [characterCache] in characterCache.insert($0, forKey: id) })
    }

    func location(id: Int) -> Single<LocationInfo> {
        if let cached = locationCache.value(forKey: id) {
            return .just(cached)
        }
        return api.location(id: id)
            .map(LocationInfo.init(entity:))
            .do(onSuccess: { [locationCache] in locationCache.insert($0, forKey: id) })
    }
}
