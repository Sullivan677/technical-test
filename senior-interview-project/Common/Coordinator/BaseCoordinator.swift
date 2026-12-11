import RxSwift
import UIKit

/// Default `Coordinator` implementation handling the parent/child lifecycle.
@MainActor
class BaseCoordinator: NSObject, Coordinator {
    let disposeBag = DisposeBag()

    weak var parent: Coordinator?
    var childs: [Coordinator] = []
    var onFinished: () -> Void = {}

    func start() {}

    func start(coordinator: Coordinator) {
        addChild(coordinator: coordinator)
        coordinator.start()
    }

    func addChild(coordinator: Coordinator) {
        childs.append(coordinator)
        coordinator.parent = self
        coordinator.onFinished = { [weak self, weak coordinator] in
            self?.childs.removeAll(where: { $0 === coordinator })
        }
    }

    func finish() {
        onFinished()
    }
}
