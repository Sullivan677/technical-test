import Foundation

/// Errors surfaced by the networking layer.
enum APIError: Error, Equatable {
    /// The request could not reach the server (no connectivity, timeout…).
    case network(String)
    /// The server answered with a non-2xx status code.
    case http(Int)
    /// The payload could not be decoded into the expected model.
    case decoding(String)
    case unknown

    /// A short, user-facing description of the error.
    var message: String {
        switch self {
        case .network:
            return "Network error. Please check your connection and try again."
        case .http(let code):
            return "The server returned an error (\(code))."
        case .decoding:
            return "Unexpected data received from the server."
        case .unknown:
            return "Something went wrong."
        }
    }
}
