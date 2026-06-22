import Foundation

/// Write to stderr and a small local log file for app-launched diagnostics.
func log(_ message: String) {
    let line = "[\(ISO8601DateFormatter().string(from: Date()))] \(message)\n"
    let data = Data(line.utf8)
    FileHandle.standardError.write(data)

    let dir = FileManager.default.homeDirectoryForCurrentUser.appendingPathComponent(".SuperVibe")
    let file = dir.appendingPathComponent("supervibe.log")
    try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
    if !FileManager.default.fileExists(atPath: file.path) {
        FileManager.default.createFile(atPath: file.path, contents: nil)
    }
    guard let handle = try? FileHandle(forWritingTo: file) else {
        return
    }
    _ = try? handle.seekToEnd()
    handle.write(data)
    try? handle.close()
}
