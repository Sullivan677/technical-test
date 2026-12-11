# Technical exercise — Senior iOS Developer

Welcome 👋. This project is a small iOS app that lists _Rick and Morty_
characters and lets you view their detail. It is **intentionally incomplete**:
the list screen is provided and working (your **reference**), the detail screen
is to be built.

The goal is not to "finish at all costs" but to assess how you design, structure
and test code within an existing architecture.

⏱️ **Estimated time: 3 to 4 hours.**

---

## Technical context

The project mirrors the production stack of the app you would work on: MVVM-C,
RxSwift + UIKit for the existing code, SwiftUI for new code, Swinject for
dependency injection, Alamofire wrapped behind a protocol, and XCTest with
hand-written fakes.

Take the time to read the **`Features/Characters/`** feature: it shows the
expected conventions (`Dependencies` struct, private `BehaviorRelay` exposed as
`Observable`, loading/error/retry handling, a coordinator that resolves the
dependencies and builds the ViewModel). The `CharactersListViewModel_Tests`
suite shows the testing conventions.

The ViewModels do not talk to the API directly: they go through a `Data/` layer
(a `CharacterRepository` that maps `Entity` values to domain models). That is
where the cache (Step 4) and the favorites storage (Step 5) live.

The app compiles and runs right now: the list shows up, and tapping a row does
nothing yet (that is one of the tasks). The detail screen shows a placeholder.

---

## What you need to deliver

The points to address are marked `⚠️ TODO (candidate)` in the code.

### Step 1 — Detail loading (`CharacterDetailViewModel`)
File: `Features/CharacterDetail/CharacterDetailViewModel.swift`

The ViewModel only contains the minimal wiring (injected dependencies + an
`onAppear()` entry point). It is up to you to design how the state is exposed to
the view and to implement the detail loading:
1. Fetch the character (`loadCharacter(characterId)`).
2. From its `originLocationId`, fetch its **origin location** (`loadLocation(id)`)
   — this is a request that **depends** on the first one.
3. Combine the two results and publish a `.loaded` / `.failed` state, observing on
   the main thread.
4. Handle the `originLocationId == nil` case (unknown origin): the character must
   still display, **without** a location.

### Step 2 — `CharacterDetailView` (SwiftUI)
File: `Features/CharacterDetail/CharacterDetailView.swift`

Implement the `.loaded` state rendering: avatar (`AsyncImage`), name, species,
gender, a status badge (Alive / Dead / Unknown), episode count, and the origin
location (name, type, dimension) — handling its absence.

### Step 3 — List → detail navigation
File: `Features/Characters/CharactersListCoordinator.swift`

Wire `showDetail(for:)` to instantiate and start a `CharacterDetailCoordinator`
(child coordinator pattern). After that, tapping a row should push the detail
screen.

### Step 4 — TTL cache in the repository
Files: `Data/Cache/TTLMemoryCache.swift`, `Data/Repository/DefaultCharacterRepository.swift`

Today the repository re-fetches from the network on every access. Implement:
1. `TTLMemoryCache` — a generic, thread-safe, time-expiring (TTL) in-memory cache,
   with an injectable clock (`now`) for testability.
2. Its integration into `DefaultCharacterRepository` (serve from the cache when
   present and not expired, otherwise call the API and populate the cache).

### Step 5 — Persisted favorites + shared state
Files: `Data/Favorites/UserDefaultsFavoritesStore.swift`, list & detail screens

1. Implement `UserDefaultsFavoritesStore`: persistence (UserDefaults) and reactive
   emission of the set of favorites.
2. Detail: a favorite button that calls `toggleFavorite`, reflecting `favorites`.
3. List: display the favorite state on the cells, updated **in real time** when it
   is toggled from the detail (combine `charactersRelay` with `favorites`).

### Step 6 — Unit tests
Write the tests (replace the `XCTSkip`) for all the work done:

- **Detail** (`CharacterDetailViewModel_Tests`): success (`.loaded` with the right
  character **and** its location), the location request using the correct
  `originLocationId`, network error → `.failed(...)`, unknown origin → loaded
  without a location.
- **Cache** (`Tests/Data/TTLMemoryCache_Tests`): hit/miss, expiration via the
  controlled clock, `removeAll`.
- **Repository** (`Tests/Data/DefaultCharacterRepository_Tests`): second access
  served from the cache (the API is called only once), refetch after expiry.
- **Favorites** (`Tests/Data/UserDefaultsFavoritesStore_Tests`): toggle adds/removes,
  persistence re-read, emission on every change.

---

## Bonus (optional, to go further)

Do as many as time allows — quality over quantity:

- Pull-to-refresh and/or list pagination (the API is paginated: `info.next`).
- Finer error handling (retry on the detail, message depending on the error type).
- Disk cache for avatars, or clean cancellation of image loads.
- Accessibility (VoiceOver, Dynamic Type).
- Splitting the SwiftUI view into reusable sub-components.
- Additional tests (cell, `Entity → model` mapping, `Character.locationId(from:)`).

---

## Evaluation criteria

| Axis | What we look at |
|------|-----------------|
| **Architecture** | Adherence to MVVM-C and to the reference feature's conventions; separation of concerns; injection via `Dependencies`. |
| **Reactive skills** | RxSwift composition (dependent requests), RxSwift → SwiftUI bridge (`@Published`), threading and memory management (`disposeBag`). |
| **State / error handling** | Consistent loading / loaded / failed states; edge cases (unknown origin, network failure). |
| **Layer / cache design** | Clean repository, correct TTL cache (expiration, thread-safety), injectable clock for tests. |
| **Persistence & shared state** | Favorites persisted and shared reactively between list and detail (no duplicated/desynchronized state). |
| **Test quality** | Nominal **and** error cases, async handled properly, fakes used well, readability (given/when/then). |

---

## Tips

- Draw heavily on `CharactersListViewModel` / its coordinator / its tests.
- Don't try to do everything: a smaller but clean and tested scope is better than
  a large sloppy one.
- Commit regularly; we are also interested in your approach.

Good luck 🚀
