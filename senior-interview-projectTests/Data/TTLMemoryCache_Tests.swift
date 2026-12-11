import XCTest
@testable import senior_interview_project

/// ⚠️ TEST SUITE TO COMPLETE — CANDIDATE (Step 6) ⚠️
///
/// Test `TTLMemoryCache` by injecting a controlled clock (`now`) to simulate the
/// passing of time without relying on real time.
final class TTLMemoryCache_Tests: XCTestCase {

    func test_insertThenValue_returnsValueBeforeExpiry() throws {
        throw XCTSkip("To be implemented by the candidate.")
    }

    func test_value_returnsNilAfterTTLExpired() throws {
        throw XCTSkip("To be implemented by the candidate.")
    }

    func test_removeAll_clearsCache() throws {
        throw XCTSkip("To be implemented by the candidate.")
    }
}
