// Writes update.json and update.sig for one platform, so helpers 0.5.0 and later install it.
// Usage: swift release/sign-update.swift <dir> <version> <file>
//   e.g. swift release/sign-update.swift relay/public/helper/mac 0.5.0 codemi-helper.zip
// The signing key (ECDSA P-256, raw, base64) lives only in this Mac's Keychain, service
// "codemi-helper-update-key". The public half is built into both helpers (Updater.publicKey /
// $UpdatePublicKey) and in update-public-key.txt.
import CryptoKit
import Foundation

let args = CommandLine.arguments
guard args.count == 4 else { FileHandle.standardError.write(Data("usage: sign-update.swift <dir> <version> <file>\n".utf8)); exit(2) }
let dir = URL(fileURLWithPath: args[1]), version = args[2], file = args[3]
guard version.range(of: #"^\d+\.\d+\.\d+$"#, options: .regularExpression) != nil else { print("bad version"); exit(2) }

let security = Process()
security.executableURL = URL(fileURLWithPath: "/usr/bin/security")
security.arguments = ["find-generic-password", "-s", "codemi-helper-update-key", "-w"]
let pipe = Pipe()
security.standardOutput = pipe
try security.run()
security.waitUntilExit()
let keyText = String(decoding: pipe.fileHandleForReading.readDataToEndOfFile(), as: UTF8.self).trimmingCharacters(in: .whitespacesAndNewlines)
guard security.terminationStatus == 0, let raw = Data(base64Encoded: keyText), let key = try? P256.Signing.PrivateKey(rawRepresentation: raw) else {
    print("signing key not found in the Keychain (codemi-helper-update-key)"); exit(1)
}
let published = try String(contentsOf: URL(fileURLWithPath: CommandLine.arguments[0]).deletingLastPathComponent().appendingPathComponent("../update-public-key.txt"), encoding: .utf8)
guard key.publicKey.rawRepresentation.base64EncodedString() == published.trimmingCharacters(in: .whitespacesAndNewlines) else { print("Keychain key doesn't match update-public-key.txt"); exit(1) }

let payload = try Data(contentsOf: dir.appendingPathComponent(file))
let sha = SHA256.hash(data: payload).map { String(format: "%02x", $0) }.joined()
let manifest = Data("{\"version\":\"\(version)\",\"file\":\"\(file)\",\"sha256\":\"\(sha)\"}\n".utf8)
let signature = try key.signature(for: manifest).rawRepresentation.base64EncodedString()
try manifest.write(to: dir.appendingPathComponent("update.json"))
try Data((signature + "\n").utf8).write(to: dir.appendingPathComponent("update.sig"))
print("Signed \(dir.lastPathComponent) \(version) (\(sha.prefix(12))…)")
