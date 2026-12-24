import Foundation

@main
struct CheckFirmwareFile {
    static func main() throws {
        let manager = FileManager.default
        let directory = manager.temporaryDirectory
            .appendingPathComponent(UUID().uuidString)
        try manager.createDirectory(at: directory,
                                    withIntermediateDirectories: false)
        defer { try? manager.removeItem(at: directory) }

        let original = try Data(contentsOf: URL(
            fileURLWithPath: CommandLine.arguments[1]))
        for name in ["flipper-z-f7-update.tgz", "Моя копия (2).TGZ"] {
            let url = directory.appendingPathComponent(name)
            try original.write(to: url)
            let first = try FirmwareFile.read(url)
            let second = try FirmwareFile.read(url)
            let saved = try Data(contentsOf: url)
            precondition(first == second && Data(first) == original)
            precondition(saved == original)
        }

        let missing = directory.appendingPathComponent("нет.tgz")
        try expect(.unreadable) { _ = try FirmwareFile.read(missing) }
        try Data("invalid".utf8).write(to: missing)
        try expect(.invalidArchive) { _ = try FirmwareFile.read(missing) }
        let other = directory.appendingPathComponent("source.tar.gz")
        precondition(!FirmwareFile.accepts(other))

        let folder = "f7-update-1.5.1"
        let files = ["firmware.dfu", "radio.bin", "resources.ths",
                     "splash.bin", "update.fuf", "updater.bin"]
            .map { folder + "/" + $0 }
        try FirmwareFile.checkLayout(root: folder + "/", files: files)
        try FirmwareFile.checkLayout(root: folder, files: files)
        try expect(.invalidArchive) {
            try FirmwareFile.checkLayout(root: folder, files: [
                folder + "/README.md"
            ])
        }
        print("Read twice, original preserved, invalid inputs rejected")
    }

    static func expect(
        _ problem: FirmwareFile.Problem, _ action: () throws -> Void
    ) throws {
        do {
            try action()
            fatalError("Expected \(problem)")
        } catch let error as FirmwareFile.Problem {
            precondition(error == problem)
        }
    }
}
