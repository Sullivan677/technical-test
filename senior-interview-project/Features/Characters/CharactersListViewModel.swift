import RxRelay
import RxSwift

/// ViewModel of the characters list screen.
///
/// This is the **reference feature**: it demonstrates the patterns expected in
/// the codebase — functional dependency injection via a `Dependencies` struct,
/// internal `BehaviorRelay` state exposed as read-only `Observable` outputs, and
/// loading / error / retry handling. It now depends on `CharacterRepository`
/// (the mapping lives in the repository, not here).
final class CharactersListViewModel: BaseViewModel {

    // MARK: Dependencies

    struct Dependencies {
        let loadCharacters: CharacterRepository.LoadCharacters
        let loadImage: ImageLoading.LoadImage
        /// Reactive stream of favorites, shared with the detail screen.
        let favorites: Observable<Set<Int>>
        /// Called when a row is tapped. Wired by the coordinator to navigation.
        let didSelect: (Character) -> Void
    }

    private let dependencies: Dependencies

    // MARK: State (private)

    private let charactersRelay = BehaviorRelay<[Character]>(value: [])
    private let loadingRelay = BehaviorRelay<Bool>(value: false)
    private let errorRelay = BehaviorRelay<String?>(value: nil)

    // MARK: Outputs

    let title = "Rick & Morty Characters"
    let cells: Observable<[CharacterCellViewModel]>
    let isLoading: Observable<Bool>
    let errorMessage: Observable<String?>

    // MARK: Init

    init(dependencies: Dependencies) {
        self.dependencies = dependencies

        let loadImage = dependencies.loadImage
        // ⚠️ TODO (candidate) — Step 5: reflect the favorite state in the cells by
        // combining `charactersRelay` with `dependencies.favorites`
        // (`Observable.combineLatest`). For now `isFavorite` stays `false`.
        cells = charactersRelay
            .map { characters in
                characters.map {
                    CharacterCellViewModel(character: $0, isFavorite: false, loadImage: loadImage)
                }
            }
        isLoading = loadingRelay.asObservable()
        errorMessage = errorRelay.asObservable()

        super.init()
    }

    // MARK: Actions

    func load() {
        loadingRelay.accept(true)
        errorRelay.accept(nil)

        dependencies
            .loadCharacters()
            .observe(on: MainScheduler.instance)
            .subscribe(
                onSuccess: { [weak self] characters in
                    self?.charactersRelay.accept(characters)
                    self?.loadingRelay.accept(false)
                },
                onFailure: { [weak self] error in
                    let message = (error as? APIError)?.message ?? APIError.unknown.message
                    self?.errorRelay.accept(message)
                    self?.loadingRelay.accept(false)
                }
            )
            .disposed(by: disposeBag)
    }

    func retry() {
        load()
    }

    func select(at index: Int) {
        let characters = charactersRelay.value
        guard characters.indices.contains(index) else { return }
        dependencies.didSelect(characters[index])
    }
}
