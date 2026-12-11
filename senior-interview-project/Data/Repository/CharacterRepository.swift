import RxSwift

/// Single entry point to character data for the ViewModels.
///
/// The repository returns **domain models** (`Character`, `LocationInfo`): the
/// mapping and the caching strategy are centralised here, out of the ViewModels.
protocol CharacterRepository {
    func characters() -> Single<[Character]>
    func character(id: Int) -> Single<Character>
    func location(id: Int) -> Single<LocationInfo>

    typealias LoadCharacters = () -> Single<[Character]>
    typealias LoadCharacter = (Int) -> Single<Character>
    typealias LoadLocation = (Int) -> Single<LocationInfo>
}
