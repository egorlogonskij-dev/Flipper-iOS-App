import Foundation

public enum FirmwareFile {
    public enum Problem: Swift.Error, Equatable {
        case unreadable
        case invalidArchive
    }

    public static func accepts(_ url: URL) -> Bool {
        url.isFileURL && url.pathExtension.lowercased() == "tgz"
    }

    static func read(_ url: URL) throws -> [UInt8] {
        guard accepts(url) else { throw Problem.invalidArchive }

        // Files shared in place may be scoped. Picker copies are already
        // readable in the app sandbox. Never modify the supplied file.
        let scoped = url.startAccessingSecurityScopedResource()
        defer {
            if scoped { url.stopAccessingSecurityScopedResource() }
        }

        var error: NSError?
        var contents: Data?
        NSFileCoordinator().coordinate(
            readingItemAt: url, options: [], error: &error
        ) { readable in
            contents = try? Data(contentsOf: readable)
        }
        guard error == nil, let contents else { throw Problem.unreadable }
        guard contents.starts(with: [0x1f, 0x8b, 0x08]) else {
            throw Problem.invalidArchive
        }
        return Array(contents)
    }

    static func checkLayout(root: String, files: [String]) throws {
        let folder = root.hasSuffix("/") ? String(root.dropLast()) : root
        guard
            !folder.isEmpty, folder != ".", folder != "..",
            !folder.contains("/"),
            files.contains(folder + "/update.fuf"),
            files.allSatisfy({ path in
                path.hasPrefix(folder + "/") &&
                !path.split(separator: "/").contains("..")
            })
        else { throw Problem.invalidArchive }
    }
}
