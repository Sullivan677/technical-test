import RxSwift
import UIKit

/// Loads and caches remote images (used for the mission patches).
protocol ImageLoading {
    func image(url: URL) -> Single<UIImage>

    typealias LoadImage = (URL) -> Single<UIImage>
}
