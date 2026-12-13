import SwiftUI

struct CharacterDetailView: View {
    @ObservedObject var viewModel: CharacterDetailViewModel

    var body: some View {
        Group {
            switch viewModel.state {
            case .idle, .loading:
                ProgressView()
            case .loaded(let content):
                ScrollView {
                    VStack(spacing: 24) {
                        header(content: content)
                        origin(location: content.location)
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                }
                .toolbar { favoriteButton }
            case .failed(let message):
                Text(message)
            }
        }
        .onAppear { viewModel.onAppear() }
    }

    private var favoriteButton: some View {
        Button {
            viewModel.toggleFavorite()
        } label: {
            Image(systemName: viewModel.isFavorite ? "heart.fill" : "heart")
                .foregroundStyle(viewModel.isFavorite ? .red : .gray)
        }
    }

    private func header(content: CharacterDetailViewModel.Content) -> some View {
        let character = content.character
        let badge = content.status.badge

        return VStack(spacing: 8) {
            AsyncImage(url: character.imageURL) { $0.resizable().scaledToFill() } placeholder: {
                Color.secondary.opacity(0.30)
            }
            .frame(width: 160, height: 160)
            .clipShape(RoundedRectangle(cornerRadius: 24))
            .accessibilityHidden(true)

            Text(character.name)
                .font(.title.bold())

            Text("\(character.species) · \(character.gender) · \(character.episodeCount) episodes")
                .font(.subheadline)

            Text(badge.title)
                .font(.caption)
                .foregroundStyle(badge.color)
                .padding(.horizontal, 10)
                .padding(.vertical, 4)
                .background(badge.color.opacity(0.15), in: Capsule())
        }
        .multilineTextAlignment(.center)
    }

    private func origin(location: LocationInfo?) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("Origin")
                .font(.headline)
            Text(location?.name ?? "Unknown origin")
            if let location {
                Text("\(location.type) · \(location.dimension)")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        }
        .padding()
        .background(Color.gray.opacity(0.15), in: RoundedRectangle(cornerRadius: 12))
    }
}
