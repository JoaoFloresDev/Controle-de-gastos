import AppKit
import CoreGraphics
import Foundation

// Batch compositor for the My Expenses Mac App Store prints (2880x1800).
// House look: flat brand background (the blue of the live set), 2-line uppercase
// headline at ONE size (the biggest that fits both lines), and the real window
// big, bleeding off the bottom edge so the UI reads at store size.
//
//   render jobs.json      jobs.json = [{"window","out","l1","l2","lang"}]

struct Job: Decodable { let window: String; let out: String; let l1: String; let l2: String; let lang: String }

let W: CGFloat = 2880, H: CGFloat = 1800
let BG = CGColor(red: 7/255, green: 85/255, blue: 176/255, alpha: 1)

func loadImage(_ path: String) -> CGImage? {
    guard let src = CGImageSourceCreateWithURL(URL(fileURLWithPath: path) as CFURL, nil) else { return nil }
    return CGImageSourceCreateImageAtIndex(src, 0, nil)
}

func makeLine(_ text: String, _ size: CGFloat, _ lang: String) -> (CTLine, CGFloat) {
    let attrs: [NSAttributedString.Key: Any] = [
        .font: NSFont.systemFont(ofSize: size, weight: .black),
        .foregroundColor: NSColor.white,
        .kern: lang.hasPrefix("ar") ? 0 : -size * 0.015,
        NSAttributedString.Key(kCTLanguageAttributeName as String): lang,
    ]
    let l = CTLineCreateWithAttributedString(NSAttributedString(string: text, attributes: attrs))
    return (l, CGFloat(CTLineGetTypographicBounds(l, nil, nil, nil)))
}

func rounded(_ r: CGRect, _ rad: CGFloat) -> CGPath {
    CGPath(roundedRect: r, cornerWidth: rad, cornerHeight: rad, transform: nil)
}

let data = try! Data(contentsOf: URL(fileURLWithPath: CommandLine.arguments[1]))
let jobs = try! JSONDecoder().decode([Job].self, from: data)
for job in jobs {
    guard let shot = loadImage(job.window) else { print("MISSING \(job.window)"); continue }
    let ctx = CGContext(data: nil, width: Int(W), height: Int(H), bitsPerComponent: 8, bytesPerRow: 0,
                        space: CGColorSpace(name: CGColorSpace.sRGB)!,
                        bitmapInfo: CGImageAlphaInfo.noneSkipLast.rawValue)!
    ctx.setFillColor(BG); ctx.fill(CGRect(x: 0, y: 0, width: W, height: H))

    let loc = Locale(identifier: job.lang)
    let t1 = job.l1.uppercased(with: loc), t2 = job.l2.uppercased(with: loc)
    let maxW: CGFloat = W - 320
    var size: CGFloat = 150
    while size > 60 {
        if makeLine(t1, size, job.lang).1 <= maxW && makeLine(t2, size, job.lang).1 <= maxW { break }
        size -= 2
    }
    let lineH = size * 1.08, top: CGFloat = 105
    for (i, t) in [t1, t2].enumerated() {
        let (l, w) = makeLine(t, size, job.lang)
        ctx.textPosition = CGPoint(x: (W - w) / 2, y: H - top - size * 0.86 - CGFloat(i) * lineH)
        CTLineDraw(l, ctx)
    }

    let winW: CGFloat = 2560
    let winH = CGFloat(shot.height) * winW / CGFloat(shot.width)
    let winTop = top + size * 0.86 + lineH + size * 0.30 + 70
    let rect = CGRect(x: (W - winW) / 2, y: H - winTop - winH, width: winW, height: winH)
    ctx.saveGState()
    ctx.setShadow(offset: CGSize(width: 0, height: -30), blur: 80, color: CGColor(gray: 0, alpha: 0.5))
    ctx.setFillColor(CGColor(red: 0.07, green: 0.07, blue: 0.07, alpha: 1))
    ctx.addPath(rounded(rect, 30)); ctx.fillPath()
    ctx.restoreGState()
    ctx.saveGState()
    ctx.addPath(rounded(rect, 30)); ctx.clip()
    ctx.interpolationQuality = .high
    ctx.draw(shot, in: rect)
    ctx.restoreGState()
    ctx.addPath(rounded(rect, 30))
    ctx.setStrokeColor(CGColor(gray: 1, alpha: 0.16)); ctx.setLineWidth(3); ctx.strokePath()

    let img = ctx.makeImage()!
    let dest = CGImageDestinationCreateWithURL(URL(fileURLWithPath: job.out) as CFURL, "public.png" as CFString, 1, nil)!
    CGImageDestinationAddImage(dest, img, nil)
    CGImageDestinationFinalize(dest)
    print("\(job.out) size=\(Int(size))")
}
