import Foundation

public class FirmwareProvider {
    public func data(
        from url: URL,
        progress: @escaping (Double) -> Void
    ) async throws -> [UInt8] {
        url.isFileURL
            ? try await readFile(url, progress: progress)
            : try await download(url, progress: progress)
    }

    func download(
        _ url: URL,
        progress: @escaping (Double) -> Void
    ) async throws -> [UInt8] {
        logger.info("downloading firmware \(url)")
        return try await URLSessionData(from: url) {
            progress($0.fractionCompleted)
        }.bytes
    }

    func readFile(
        _ url: URL,
        progress: @escaping (Double) -> Void
    ) async throws -> [UInt8] {
        defer { progress(1.0) }
        return try FirmwareFile.read(url)
    }
}
