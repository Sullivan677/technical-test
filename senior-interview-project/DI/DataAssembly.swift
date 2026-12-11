import Swinject

/// Registers the data layer: repository (+ cache) and the favorites store.
final class DataAssembly: Assembly {
    func assemble(container: Container) {
        container.register(CharacterRepository.self) { resolver in
            DefaultCharacterRepository(api: resolver.resolve(RickAndMortyAPI.self)!)
        }.inObjectScope(.container)

        container.register(FavoritesStore.self) { _ in
            UserDefaultsFavoritesStore()
        }.inObjectScope(.container)
    }
}
