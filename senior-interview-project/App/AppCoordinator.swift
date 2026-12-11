import UIKit

/// Root coordinator of the application.
///
/// It owns the key `UIWindow`, creates the root `UINavigationController` and
/// starts the first feature (the launches list).
@MainActor
final class AppCoordinator: BaseCoordinator {
    private let window: UIWindow
    private let navigationController = UINavigationController()

    init(window: UIWindow) {
        self.window = window
        super.init()
    }

    override func start() {
        window.rootViewController = navigationController
        window.makeKeyAndVisible()

        let charactersCoordinator = CharactersListCoordinator(navigationController: navigationController)
        start(coordinator: charactersCoordinator)
    }
}
