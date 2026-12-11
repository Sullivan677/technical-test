import SwiftUI

struct CharacterDetailView: View {
    @ObservedObject var viewModel: CharacterDetailViewModel

    var body: some View {
        Text(String(describing: viewModel.state))
            .onAppear { viewModel.onAppear() }
    }
}
