import Combine
import RxSwift

@MainActor
final class CharacterDetailViewModel: ObservableObject {
    struct Content: Equatable {
        let character: Character
        let location: LocationInfo?
    }

    // MARK: Dependencies

    struct Dependencies {
        let loadCharacter: CharacterRepository.LoadCharacter
        let loadLocation: CharacterRepository.LoadLocation
        /// Reactive stream of favorites, shared with the list.
        let favorites: Observable<Set<Int>>
        let toggleFavorite: (Int) -> Void
    }

    @Published
    private(set) var state: LoadingState<Content> = .idle

    @Published
    private(set) var isFavorite = false

    private let characterId: Int
    private let dependencies: Dependencies
    private let disposeBag = DisposeBag()

    // MARK: Constructors

    init(characterId: Int, dependencies: Dependencies) {
        self.characterId = characterId
        self.dependencies = dependencies
    }

    func onAppear() {
        guard state == .idle else { return }
        observeFavorites()
        load()
    }

    private func load() {
        state = .loading

        let loadLocation = dependencies.loadLocation

        dependencies
            .loadCharacter(characterId)
            .flatMap(
                { character -> Single<Content> in
                    guard let locationId = character.originLocationId else {
                        return .just(.init(character: character, location: nil))
                    }
                    return loadLocation(locationId)
                        .map { location in
                            Content(
                                character: character,
                                location: location
                            )
                        }
                })
            .observe(on: MainScheduler.instance)
            .subscribe(onSuccess: { [weak self] content in
                self?.state = .loaded(content)
            },
                       onFailure: { [weak self] error in
                let message = (error as? APIError)?.message ?? APIError.unknown.message
                self?.state = .failed(message)
            }
            )
            .disposed(by: disposeBag)
    }

    private func observeFavorites() {
        let characterId = characterId

        dependencies.favorites
            .map { $0.contains(characterId) }
            .observe(on: MainScheduler.instance)
            .subscribe(onNext: { [weak self] isFavorite in
                self?.isFavorite = isFavorite
            })
            .disposed(by: disposeBag)
    }

    // MARK: Actions

    func toggleFavorite() {
        dependencies.toggleFavorite(characterId)
    }
}
