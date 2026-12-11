import Combine
import Foundation
import RxSwift

/// ViewModel of the character detail screen (SwiftUI).
///
/// ⚠️ FEATURE TO COMPLETE — CANDIDATE ⚠️
@MainActor
final class CharacterDetailViewModel: ObservableObject {

    struct Dependencies {
        let loadCharacter: CharacterRepository.LoadCharacter
        let loadLocation: CharacterRepository.LoadLocation
        /// Reactive stream of favorites, shared with the list.
        let favorites: Observable<Set<Int>>
        let toggleFavorite: (Int) -> Void
    }

    @Published
    private(set) var state: LoadingState<Character> = .idle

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

        dependencies
            .loadCharacter(characterId)
            .observe(on: MainScheduler.instance)
            .subscribe(onSuccess: { [weak self] character in
                self?.state = .loaded(character)
            },
                       onFailure: { [weak self] error in
                let message = (error as? APIError)?.message ?? APIError.unknown.message
                self?.state = .failed(message)
            }
            )
            .disposed(by: disposeBag)
    }
}
