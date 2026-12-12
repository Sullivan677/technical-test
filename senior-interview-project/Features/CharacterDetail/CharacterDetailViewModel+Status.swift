import SwiftUI

extension CharacterDetailViewModel {

    enum Status: String {
        case alive
        case dead
        case unknown

        init(character: Character) {
            self = Status(rawValue: character.status.lowercased()) ?? .unknown
        }

        var badge: (title: String, color: Color) {
            switch self {
            case .alive:
                return (title: "Alive", color: .green)
            case .dead:
                return (title: "Dead", color: .red)
            case .unknown:
                return (title: "Unknown", color: .gray)
            }
        }
    }
}

extension CharacterDetailViewModel.Content {
    var status: CharacterDetailViewModel.Status {
        CharacterDetailViewModel.Status(character: character)
    }
}
