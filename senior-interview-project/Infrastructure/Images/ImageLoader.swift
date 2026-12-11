import RxSwift
import UIKit

/// `ImageLoading` implementation backed by `URLSession` with an in-memory cache.
final class ImageLoader: ImageLoading {
    private let session: URLSession
    private let cache = NSCache<NSURL, UIImage>()

    init(session: URLSession = .shared) {
        self.session = session
    }

    func image(url: URL) -> Single<UIImage> {
        Single.create { [session, cache] observer in
            if let cached = cache.object(forKey: url as NSURL) {
                observer(.success(cached))
                return Disposables.create()
            }

            let task = session.dataTask(with: url) { data, _, error in
                if let data, let image = UIImage(data: data) {
                    cache.setObject(image, forKey: url as NSURL)
                    observer(.success(image))
                } else {
                    observer(.failure(error ?? APIError.unknown))
                }
            }
            task.resume()

            return Disposables.create { task.cancel() }
        }
    }
}
