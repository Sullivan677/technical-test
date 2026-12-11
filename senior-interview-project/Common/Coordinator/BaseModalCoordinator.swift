import UIKit

/// Coordinator that presents its navigation stack modally from a presenter.
///
/// Mirrors the `BaseModalCoordinator` of Chargemap iOS.
@MainActor
class BaseModalCoordinator<T: UIViewController>: BaseNavigationCoordinator<T> {
    let presenter: UIViewController

    init(
        presenter: UIViewController
        , navigationController: UINavigationController = UINavigationController()
    ) {
        self.presenter = presenter
        super.init(navigationController: navigationController)
    }

    override func show(rootViewController: T) {
        navigationController.setViewControllers([ rootViewController ], animated: false)
        presenter.present(navigationController, animated: true)
    }
}
