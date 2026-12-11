import UIKit

/// View model for a single row of the characters list.
///
/// It exposes ready-to-display values (no formatting logic left in the cell)
/// and the closure used to lazily load the avatar.
struct CharacterCellViewModel {
    let name: String
    let subtitle: String
    let statusText: String
    let statusColor: UIColor
    let imageURL: URL?
    let isFavorite: Bool
    let loadImage: ImageLoading.LoadImage

    init(character: Character, isFavorite: Bool, loadImage: @escaping ImageLoading.LoadImage) {
        name = character.name
        subtitle = "\(character.species) · \(character.gender)"

        switch character.status.lowercased() {
        case "alive":
            statusText = "Alive"
            statusColor = .systemGreen
        case "dead":
            statusText = "Dead"
            statusColor = .systemRed
        default:
            statusText = "Unknown"
            statusColor = .systemGray
        }

        imageURL = character.imageURL
        self.isFavorite = isFavorite
        self.loadImage = loadImage
    }
}
