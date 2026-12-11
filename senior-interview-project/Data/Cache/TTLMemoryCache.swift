import Foundation

/// Generic in-memory cache with time-based expiration (TTL).
///
/// ⚠️ TO COMPLETE — CANDIDATE ⚠️
///
/// The clock is injectable (`now`) so expiration can be tested without relying
/// on real time. The implementation must be **thread-safe**.
final class TTLMemoryCache<Key: Hashable, Value> {

    private let ttl: TimeInterval
    private let now: () -> Date

    init(ttl: TimeInterval, now: @escaping () -> Date = { Date() }) {
        self.ttl = ttl
        self.now = now
    }

    /// Returns the value if present **and** not expired, otherwise `nil`.
    func value(forKey key: Key) -> Value? {
        // ⚠️ TODO (candidate) — Step 4: read the entry, return nil if it is
        // missing or expired (compare `now()` against the stored expiry / `ttl`).
        return nil
    }

    /// Inserts a value, timestamped for expiration.
    func insert(_ value: Value, forKey key: Key) {
        // ⚠️ TODO (candidate) — Step 4: store the value with its expiry date.
    }

    func removeAll() {
        // ⚠️ TODO (candidate) — Step 4.
    }
}
