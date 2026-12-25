import SafariServices
import UIKit

/// Opens a web page inside the app.
class ViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        let button = UIButton(
            configuration: .borderedProminent(),
            primaryAction: UIAction(title: "Open apple.com") { [weak self] _ in self?.openBrowser() }
        )
        button.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(button)
        NSLayoutConstraint.activate([
            button.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            button.centerYAnchor.constraint(equalTo: view.centerYAnchor),
        ])
    }

    private func openBrowser() {
        guard let url = URL(string: "https://www.apple.com/") else { return }
        let configuration = SFSafariViewController.Configuration()
        configuration.entersReaderIfAvailable = false
        present(SFSafariViewController(url: url, configuration: configuration), animated: true)
    }
}
