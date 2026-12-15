import Foundation
import Support

/// The editor's failure message: the titles of the build steps in the UI language (an unknown step keeps its id) and
/// the failed step's reason.
enum BuildSummary {
  static let maxReasonLength = 200

  /// A step's raw English message made fit for the window (the build folder with the full report is removed, and people
  /// send screenshots of the window): one line of at most `maxReasonLength` characters, secrets masked, the home folder
  /// as `~`.
  static func reason(_ message: String) -> String {
    let line = message.split(whereSeparator: \.isWhitespace).joined(separator: " ")
    // Not followed by more of a name: the home of another account named like this one plus a suffix stays as it is.
    let home = NSRegularExpression.escapedPattern(for: NSHomeDirectory()) + #"(?![\w.-])"#
    let tidied = SecretRedactor.redact(line).replacingOccurrences(of: home, with: "~", options: .regularExpression)
    return tidied.count > maxReasonLength ? tidied.prefix(maxReasonLength) + "…" : tidied
  }

  static func stepTitle(_ id: String) -> String {
    switch id {
    case "preflight": UIText.string("step.preflight")
    case "probe": UIText.string("step.probe")
    case "copy": UIText.string("step.copy")
    case "patch-plist": UIText.string("step.patch-plist")
    case "clean": UIText.string("step.clean")
    case "snapshot-source": UIText.string("step.snapshot-source")
    case "recheck-source": UIText.string("step.recheck-source")
    case "launcher": UIText.string("step.launcher")
    case "badge": UIText.string("step.badge")
    case "entitlements": UIText.string("step.entitlements")
    case "sign": UIText.string("step.sign")
    case "requirement": UIText.string("step.requirement")
    case "verify": UIText.string("step.verify")
    case "smoke": UIText.string("step.smoke")
    default: id
    }
  }
}
