# Senior iOS Interview Project

Technical assessment project for hiring a **senior** iOS developer (Chargemap
team). It intentionally reproduces the technologies and architecture used in
`chargemap-ios`.

> 📄 **The exercise instructions are in [`CANDIDATE.md`](CANDIDATE.md).**

## Tech stack

- **Architecture**: MVVM-C (Model – View – ViewModel – Coordinator)
- **UI**: UIKit + RxSwift/RxCocoa for the list ("legacy" code), **SwiftUI** for the
  detail screen ("new" code), embedded via `UIHostingController`
- **Reactive**: RxSwift (RxSwift / RxCocoa / RxRelay) + Combine (`@Published`) on the SwiftUI side
- **Networking**: Alamofire wrapped behind a protocol (`HTTPClient`), `Codable` decoding
- **Data layer**: `CharacterRepository` (Entity → model mapping), in-memory TTL cache,
  persisted favorites (`UserDefaults`) exposed reactively
- **Dependency injection**: Swinject (`DIContainer` + `Assembly`)
- **Tests**: XCTest, hand-written fakes, `BaseTestCase` + `SafeExpectation`

## API

[Rick and Morty API](https://rickandmortyapi.com) — REST, public, **no key required**:

- `GET /api/character` — list of characters
- `GET /api/character/{id}` — character detail
- `GET /api/location/{id}` — location detail

## Requirements

- Xcode 26+
- An iOS 26.5+ simulator
- An internet connection (the app calls a remote API)

Dependencies are managed with **Swift Package Manager** and resolved automatically
when opening the project in Xcode.

## Running the app

```bash
open senior-interview-project.xcodeproj
# Cmd+R on an iOS simulator
```

Or from the command line:

```bash
xcodebuild build \
  -project senior-interview-project.xcodeproj \
  -scheme senior-interview-project \
  -destination 'platform=iOS Simulator,name=iPhone 17 Pro'
```

## Running the tests

```bash
xcodebuild test \
  -project senior-interview-project.xcodeproj \
  -scheme senior-interview-project \
  -destination 'platform=iOS Simulator,name=iPhone 17 Pro'
```

Initially: the `CharactersListViewModel_Tests` suite passes (reference example);
the other suites contain `skipped` tests to be implemented.

## Structure

```
senior-interview-project/
├── App/                  # AppCoordinator (entry point)
├── Common/               # MVVM-C base classes (provided)
│   └── Coordinator/
├── DI/                   # DIContainer + Assembly (provided)
├── Infrastructure/
│   ├── Network/          # HTTPClient (Alamofire), APIError (provided)
│   ├── RickAndMorty/     # RickAndMortyAPI + client (provided)
│   └── Images/           # ImageLoader (provided)
├── Domain/
│   ├── Entity/           # CharacterEntity, LocationEntity (provided)
│   └── Model/            # Character, LocationInfo (provided)
├── Data/
│   ├── Repository/       # CharacterRepository + Default… (provided; cache = 🚧)
│   ├── Cache/            # 🚧 TTLMemoryCache — TO COMPLETE
│   └── Favorites/        # FavoritesStore (provided) + UserDefaults… (🚧 TO COMPLETE)
└── Features/
    ├── Characters/       # ✅ List — PROVIDED and working (reference)
    └── CharacterDetail/  # 🚧 Detail — TO COMPLETE (SwiftUI)

senior-interview-projectTests/
├── Utils/                # BaseTestCase, SafeExpectation (provided)
├── Mocks/                # Fake…API, FakeCharacterRepository, FakeFavoritesStore, mocks (provided)
├── Data/                 # 🚧 cache / repository / favorites tests — TO COMPLETE
├── CharactersListViewModel_Tests.swift   # ✅ complete example
└── CharacterDetailViewModel_Tests.swift  # 🚧 to complete
```
