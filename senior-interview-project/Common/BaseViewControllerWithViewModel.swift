import RxSwift
import UIKit

/// Base `UIViewController` bound to a typed ViewModel.
///
/// It exposes a `disposeBag` for RxSwift bindings and enforces ViewModel
/// injection through the initializer, mirroring Chargemap iOS.
class BaseViewControllerWithViewModel<ViewModel>: UIViewController {
    let viewModel: ViewModel
    let disposeBag = DisposeBag()

    init(viewModel: ViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented, use init(viewModel:) instead.")
    }
}
