import Capacitor
import UIKit

/// Framework adapter: hosts the connect page and nothing else.
class ShellViewController: CAPBridgeViewController {
    override func capacitorDidLoad() {
        bridge?.registerPluginInstance(ConnectionPlugin())
    }

    var serverOpen: Bool { presentedViewController is ServerViewController }

    func show(_ server: ServerViewController) {
        present(server, animated: false)
    }

    /// The server view sent the user back: the page re-reads the route through launch().
    func returned(with route: ShellRoute) {
        ShellRoute.set(route)
        webView?.reload()
    }

    /// A notification tap was recorded: launch() opens its server, over whatever is up now.
    func reopenForTap() {
        if let server = presentedViewController as? ServerViewController {
            server.dismiss(animated: false) { [weak self] in self?.webView?.reload() }
        } else {
            webView?.reload()
        }
    }
}
