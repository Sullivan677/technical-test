import UIKit

/// Coordinator for the character detail: it builds the ViewModel and embeds the
/// SwiftUI view into the navigation stack via `BaseUIHostingController`.
final class CharacterDetailCoordinator: BaseNavigationCoordinator<UIViewController> {
    private let character: Character

    init(navigationController: UINavigationController, character: Character) {
        self.character = character
        super.init(navigationController: navigationController)
    }

    override func start() {
        let repository: CharacterRepository = DIContainer.shared.resolve()
        let favoritesStore: FavoritesStore = DIContainer.shared.resolve()

        let viewModel = CharacterDetailViewModel(
            characterId: character.id,
            dependencies: .init(
                loadCharacter: repository.character(id:),
                loadLocation: repository.location(id:),
                favorites: favoritesStore.favorites,
                toggleFavorite: favoritesStore.toggle
            )
        )

        let hostingController = BaseUIHostingController(rootView: CharacterDetailView(viewModel: viewModel))
        hostingController.title = character.name

        show(rootViewController: hostingController)
    }
}
