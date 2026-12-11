import UIKit

/// Coordinator that drives a `UINavigationController`.
///
/// Subclasses override `start()`, build their root `UIViewController` of type
/// `T` and call `launch(rootViewController:)` to display it.
@MainActor
class BaseNavigationCoordinator<T: UIViewController>: BaseCoordinator {
    let navigationController: UINavigationController

    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
        super.init()
    }

    func launch(rootViewController: T) {
        show(rootViewController: rootViewController)
    }

    /// Default presentation: push onto the navigation stack. When the stack is
    /// empty (root of the app) `pushViewController` behaves as the root screen.
    func show(rootViewController: T) {
        navigationController.pushViewController(rootViewController, animated: true)
    }
}
