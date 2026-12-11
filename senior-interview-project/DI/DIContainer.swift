import Swinject

/// Lightweight wrapper around a Swinject `Container`, exposed as a singleton.
///
/// Mirrors the `DIContainer` of Chargemap iOS: assemblies register the
/// dependencies once, and `resolve()` returns them by inferred type.
final class DIContainer {
    static let shared = DIContainer()

    let container = Container()

    private init() {
        let assemblies: [Assembly] = [
            APIAssembly(),
            DataAssembly()
        ]
        _ = Assembler(assemblies, container: container)
    }

    func resolve<T>() -> T {
        guard let resolved = container.resolve(T.self) else {
            fatalError("DIContainer could not resolve \(T.self). Did you forget to register it in an Assembly?")
        }
        return resolved
    }
}
