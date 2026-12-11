import Alamofire
import Foundation
import RxSwift

/// Minimal reactive HTTP abstraction.
///
/// Chargemap iOS wraps Alamofire behind a `NetworkCaller` returning RxSwift
/// observables. We keep the same idea in a slimmer form: a protocol returning a
/// `Single<T>` so it can be injected and faked in tests.
protocol HTTPClient {
    func get<T: Decodable>(_ url: URL) -> Single<T>
}

/// Concrete `HTTPClient` backed by Alamofire, decoding JSON into `Decodable`
/// models. Errors are normalised into `APIError`.
final class APIClient: HTTPClient {
    private let session: Session
    private let decoder: JSONDecoder

    init(session: Session = .default, decoder: JSONDecoder = APIClient.makeDecoder()) {
        self.session = session
        self.decoder = decoder
    }

    static func makeDecoder() -> JSONDecoder {
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        return decoder
    }

    func get<T: Decodable>(_ url: URL) -> Single<T> {
        Single.create { [session, decoder] observer in
            let request = session
                .request(url, method: .get)
                .validate()
                .responseData { response in
                    switch response.result {
                    case .success(let data):
                        do {
                            let decoded = try decoder.decode(T.self, from: data)
                            observer(.success(decoded))
                        } catch {
                            observer(.failure(APIError.decoding(String(describing: error))))
                        }
                    case .failure(let error):
                        if let statusCode = response.response?.statusCode, !(200..<300).contains(statusCode) {
                            observer(.failure(APIError.http(statusCode)))
                        } else {
                            observer(.failure(APIError.network(error.localizedDescription)))
                        }
                    }
                }

            return Disposables.create { request.cancel() }
        }
    }
}
