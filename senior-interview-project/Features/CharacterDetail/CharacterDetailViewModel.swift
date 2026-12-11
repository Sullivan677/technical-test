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

    private let characterId: Int
    private let dependencies: Dependencies

    init(characterId: Int, dependencies: Dependencies) {
        self.characterId = characterId
        self.dependencies = dependencies
    }

    func onAppear() {
        // ⚠️ TODO (candidate) — Step 1: load the character and its origin
        // location, then expose the resulting state to the view.
    }
}
