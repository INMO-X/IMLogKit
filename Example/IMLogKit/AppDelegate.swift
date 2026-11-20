import IMLogKit
import UIKit

@main
class AppDelegate: UIResponder, UIApplicationDelegate {

    func application(_ application: UIApplication,
                     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        // 首次访问 shared 时把文件 logger 加进全局 DDLog。
        IMAppLogger.shared.log("app launched")
        return true
    }
}
