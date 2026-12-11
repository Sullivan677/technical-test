import UIKit

/// Coordinator of the characters list.
///
/// It resolves the dependencies from the DI container, builds the ViewModel
/// (injecting the repository, image loader and favorites store as closures /
/// observables) and pushes the screen.
final class CharactersListCoordinator: BaseNavigationCoordinator<CharactersListViewController> {

    override func start() {
        let repository: CharacterRepository = DIContainer.shared.resolve()
        let imageLoader: ImageLoading = DIContainer.shared.resolve()
        let favoritesStore: FavoritesStore = DIContainer.shared.resolve()

        let viewModel = CharactersListViewModel(dependencies: .init(
            loadCharacters: repository.characters,
            loadImage: imageLoader.image(url:),
            favorites: favoritesStore.favorites,
            didSelect: { [weak self] character in
                self?.showDetail(for: character)
            }
        ))

        let viewController = CharactersListViewController(viewModel: viewModel)
        launch(rootViewController: viewController)
    }

    private func showDetail(for character: Character) {
        let detailCoordinator = CharacterDetailCoordinator(
            navigationController: navigationController,
            character: character
        )
        start(coordinator: detailCoordinator)
    }
}
