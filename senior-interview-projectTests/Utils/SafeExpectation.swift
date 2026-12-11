import XCTest

/// `XCTestExpectation` that can be fulfilled several times without crashing.
///
/// Handy for reactive tests where an observable may emit more than expected.
/// Mirrors the `SafeExpectation` helper of Chargemap iOS.
final class SafeExpectation: XCTestExpectation, @unchecked Sendable {
    private var isAlreadyFulfilled = false

    override func fulfill() {
        guard !isAlreadyFulfilled else { return }
        isAlreadyFulfilled = true
        super.fulfill()
    }
}
