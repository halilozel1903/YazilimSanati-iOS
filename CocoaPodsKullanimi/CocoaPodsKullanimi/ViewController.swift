import MBProgressHUD
import UIKit

/// Shows a loading indicator while the app does some work.
class ViewController: UIViewController {
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        load()
    }

    private func load() {
        let hud = MBProgressHUD.showAdded(to: view, animated: true)
        hud.label.text = "Loading"
        Task {
            // Replace this with real work, such as a network request.
            try? await Task.sleep(for: .seconds(5))
            hud.hide(animated: true)
        }
    }
}
