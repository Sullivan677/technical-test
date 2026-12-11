import Combine
import Foundation
import RxSwift

/// ViewModel of the character detail screen (SwiftUI).
///
/// ⚠️ FEATURE TO COMPLETE — CANDIDATE ⚠️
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
}
