import UIKit

/// Navigation abstraction of the MVVM-C architecture.
///
/// A Coordinator owns the navigation flow of a feature: it builds the
/// ViewModel(s) and ViewController(s), injects their dependencies and manages
/// child coordinators. This mirrors the `Coordinator` protocol of Chargemap iOS.
@MainActor
protocol Coordinator: NSObject {
    var parent: Coordinator? { get set }
    var childs: [Coordinator] { get set }
    var onFinished: () -> Void { get set }

    /// Entry point of the coordinator. Build the UI and present it here.
    func start()

    /// Start a child coordinator and retain it until it finishes.
    func start(coordinator: Coordinator)

    /// Notify the parent that this coordinator is done.
    func finish()
}
