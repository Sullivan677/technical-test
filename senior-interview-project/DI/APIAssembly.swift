import Swinject

/// Registers the networking / infrastructure dependencies.
final class APIAssembly: Assembly {
    func assemble(container: Container) {
        container.register(HTTPClient.self) { _ in
            APIClient()
        }.inObjectScope(.container)

        container.register(RickAndMortyAPI.self) { resolver in
            RickAndMortyAPIClient(client: resolver.resolve(HTTPClient.self)!)
        }.inObjectScope(.container)

        container.register(ImageLoading.self) { _ in
            ImageLoader()
        }.inObjectScope(.container)
    }
}
