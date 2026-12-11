import RxSwift
import XCTest

/// Base test case providing a shared `DisposeBag` and a `SafeExpectation`
/// helper, mirroring the reactive testing setup of Chargemap iOS.
class BaseTestCase: XCTestCase {
    var disposeBag = DisposeBag()
    private var pendingExpectations: [XCTestExpectation] = []

    override func setUp() {
        super.setUp()
        disposeBag = DisposeBag()
        pendingExpectations = []
    }

    func safeExpectation(_ description: String) -> SafeExpectation {
        let expectation = SafeExpectation(description: description)
        pendingExpectations.append(expectation)
        return expectation
    }

    func waitForSafeExpectations(timeout: TimeInterval = 5) {
        guard !pendingExpectations.isEmpty else { return }
        wait(for: pendingExpectations, timeout: timeout)
        pendingExpectations.removeAll()
    }
}
