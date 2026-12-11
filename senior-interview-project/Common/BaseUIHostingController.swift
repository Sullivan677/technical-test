import SwiftUI

/// Hosts a SwiftUI `View` inside the UIKit navigation stack.
///
/// New screens are written in SwiftUI and embedded through this controller,
/// exactly like the `BaseUIHostingController` of Chargemap iOS.
final class BaseUIHostingController<Content: View>: UIHostingController<Content> {
    override func viewWillAppear(_ animated: Bool) {
        let rootType = type(of: rootView)
        print("viewWillAppear: \(rootType)")
        super.viewWillAppear(animated)
    }
}
