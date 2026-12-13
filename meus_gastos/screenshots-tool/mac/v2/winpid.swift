import CoreGraphics
import Foundation
// winpid <pid>: prints "<windowNumber> <w> <h>" of the largest on-screen window owned by pid.
let pid = Int(CommandLine.arguments[1]) ?? -1
let list = CGWindowListCopyWindowInfo([.optionOnScreenOnly, .excludeDesktopElements], kCGNullWindowID) as? [[String: Any]] ?? []
var best: (Int, Double, Double)? = nil
for w in list {
    guard (w[kCGWindowOwnerPID as String] as? Int) == pid else { continue }
    let b = w[kCGWindowBounds as String] as? [String: Any] ?? [:]
    let ww = (b["Width"] as? Double) ?? 0, hh = (b["Height"] as? Double) ?? 0
    if ww * hh > (best.map { $0.1 * $0.2 } ?? 0) { best = (w[kCGWindowNumber as String] as? Int ?? 0, ww, hh) }
}
if let b = best { print(b.0, Int(b.1), Int(b.2)) }
