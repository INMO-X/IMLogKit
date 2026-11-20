import UIKit
import IMLogKit

final class ViewController: UIViewController {

    private let infoLabel = UILabel()
    private var counter = 0

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "IMLogKit"
        view.backgroundColor = .systemBackground

        infoLabel.numberOfLines = 0
        infoLabel.font = .preferredFont(forTextStyle: .footnote)

        let writeButton = UIButton(type: .system, primaryAction: UIAction(title: "写 10 条日志") { [weak self] _ in
            self?.writeLogs()
        })
        let archiveButton = UIButton(type: .system, primaryAction: UIAction(title: "打包 zip") { [weak self] _ in
            self?.archive()
        })

        let stack = UIStackView(arrangedSubviews: [writeButton, archiveButton, infoLabel])
        stack.axis = .vertical
        stack.spacing = 16
        stack.alignment = .leading
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 24),
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor)
        ])

        render(zipPath: nil)
    }

    private func writeLogs() {
        for _ in 0..<10 {
            counter += 1
            IMAppLogger.shared.log("example log #\(counter)")
        }
        IMAppLogger.shared.log("example warning", level: .warning)
        render(zipPath: nil)
    }

    private func archive() {
        IMAppLogger.shared.archiveLogs(includingFolderAtPath: nil) { [weak self] zipPath in
            self?.render(zipPath: zipPath ?? "打包失败")
        }
    }

    private func render(zipPath: String?) {
        let files = (try? FileManager.default.contentsOfDirectory(atPath: IMAppLogger.shared.logsDirectory)) ?? []
        infoLabel.text = """
        日志目录：\(IMAppLogger.shared.logsDirectory)
        文件数：\(files.count) / \(IMAppLogger.maxFileCount)，单个上限 \(IMAppLogger.maxFileSize / 1024 / 1024) MB
        本次写入：\(counter) 条
        zip：\(zipPath ?? "-")
        """
    }
}
