import UIKit
import Capacitor

/// Bridge view controller for Blackout Power Planner. Registers the
/// app-local BlackoutBridgePlugin plugin before the page loads.
class ViewController: CAPBridgeViewController {
    override func capacitorDidLoad() {
        bridge?.registerPluginInstance(BlackoutBridgePlugin())
    }
}
