import XCTest
@testable import senior_interview_project

/// ⚠️ TEST SUITE TO COMPLETE — CANDIDATE (Step 6) ⚠️
///
/// Test `TTLMemoryCache` by injecting a controlled clock (`now`) to simulate the
/// passing of time without relying on real time.
final class TTLMemoryCache_Tests: XCTestCase {

    func test_insertThenValue_returnsValueBeforeExpiry() throws {
        // given
        var currentDate = Date(timeIntervalSince1970: 0)
        let sut = TTLMemoryCache<String, Int>(ttl: 60, now: { currentDate })
        sut.insert(42, forKey: "answer")

        // when
        currentDate += 59

        // then
        XCTAssertEqual(sut.value(forKey: "answer"), 42)
        XCTAssertNil(sut.value(forKey: "unknown"))
    }

    func test_value_returnsNilAfterTTLExpired() throws {
        // given
        var currentDate = Date(timeIntervalSince1970: 0)
        let sut = TTLMemoryCache<String, Int>(ttl: 60, now: { currentDate })
        sut.insert(42, forKey: "answer")

        // when
        currentDate += 60

        // then
        XCTAssertNil(sut.value(forKey: "answer"))
    }

    func test_removeAll_clearsCache() throws {
        // given
        let sut = TTLMemoryCache<String, Int>(ttl: 60)
        sut.insert(1, forKey: "a")
        sut.insert(2, forKey: "b")

        // when
        sut.removeAll()

        // then
        XCTAssertNil(sut.value(forKey: "a"))
        XCTAssertNil(sut.value(forKey: "b"))
    }
}
