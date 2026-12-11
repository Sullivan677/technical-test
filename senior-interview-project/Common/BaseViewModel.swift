import Foundation
import RxSwift

/// Base class for every ViewModel of the app.
///
/// It provides a `DisposeBag` shared by all reactive subscriptions of the
/// ViewModel. This mirrors the `BaseViewModel` used in the Chargemap iOS app.
public class BaseViewModel: NSObject {
    let disposeBag = DisposeBag()

    public override init() {
        super.init()
    }
}
