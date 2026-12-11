import SwiftUI

/// Character detail screen, in SwiftUI.
///
/// ⚠️ VIEW TO COMPLETE — CANDIDATE ⚠️
struct CharacterDetailView: View {
    @ObservedObject var viewModel: CharacterDetailViewModel

    var body: some View {
        // ⚠️ TODO (candidate) — Step 2: display the character detail.
        Text("Detail — to be implemented")
            .onAppear { viewModel.onAppear() }
    }
}
