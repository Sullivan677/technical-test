import Foundation

final class TTLMemoryCache<Key: Hashable, Value> {

    private let ttl: TimeInterval
    private let now: () -> Date
    private let lock = NSLock()

    private var values: [Key: Value] = [:]
    private var expiryDates: [Key: Date] = [:]

    init(
        ttl: TimeInterval,
        now: @escaping () -> Date = { Date() }
    ) {
        self.ttl = ttl
        self.now = now
    }

    func value(forKey key: Key) -> Value? {
        lock.lock()
        defer { lock.unlock() }

        guard let expiryDate = expiryDates[key], now() < expiryDate else {
            return nil
        }
        return values[key]
    }

    func insert(_ value: Value, forKey key: Key) {
        lock.lock()
        defer { lock.unlock() }

        values[key] = value
        expiryDates[key] = now().addingTimeInterval(ttl)
    }

    func removeAll() {
        lock.lock()
        defer { lock.unlock() }

        values.removeAll()
        expiryDates.removeAll()
    }
}
