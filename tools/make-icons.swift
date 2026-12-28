// Draws the icon, the launch picture and the two pictures Google Play asks for.
// Run it from the project's root: swift tools/make-icons.swift
//
// A station on a line, on a board square. The measures are those of Android's icon, which is 108 wide
// and shows the 72 in its middle. The same drawing stands in app/android/app/src/main/res/drawable.
import AppKit

struct Look {
  let light, dark, line, ring, station: Int
}

let day = Look(light: 0xDCE5ED, dark: 0x7D99B3, line: 0xC62A35, ring: 0x16293D, station: 0xFFFFFF)
let night = Look(light: 0x1F3850, dark: 0x16293D, line: 0xD5404A, ring: 0xFFFFFF, station: 0x16293D)
/// For the icon that iOS colours itself: only how bright each part is counts.
let tinted = Look(light: 0x2B2B2B, dark: 0x161616, line: 0x9A9A9A, ring: 0xFFFFFF, station: 0x161616)

func color(_ hex: Int) -> CGColor {
  CGColor(
    srgbRed: CGFloat(hex >> 16 & 255) / 255, green: CGFloat(hex >> 8 & 255) / 255,
    blue: CGFloat(hex & 255) / 255, alpha: 1)
}

/// Draws a picture of `width` by `height`, with the origin at the top left, and saves it.
func save(_ path: String, _ width: Int, _ height: Int, opaque: Bool, _ draw: (CGContext) -> Void) {
  let alpha: CGImageAlphaInfo = opaque ? .noneSkipLast : .premultipliedLast
  let context = CGContext(
    data: nil, width: width, height: height, bitsPerComponent: 8, bytesPerRow: 0,
    space: CGColorSpace(name: CGColorSpace.sRGB)!, bitmapInfo: alpha.rawValue)!
  context.translateBy(x: 0, y: CGFloat(height))
  context.scaleBy(x: 1, y: -1)
  draw(context)
  let png = NSBitmapImageRep(cgImage: context.makeImage()!).representation(using: .png, properties: [:])!
  try! png.write(to: URL(fileURLWithPath: path))
}

func board(_ context: CGContext, _ look: Look, columns: ClosedRange<Int>, rows: ClosedRange<Int>) {
  // Soft edges would leave thin seams between the squares.
  context.setShouldAntialias(false)
  defer { context.setShouldAntialias(true) }
  for row in rows {
    for column in columns {
      context.setFillColor(color((row + column) % 2 == 0 ? look.dark : look.light))
      context.fill(CGRect(x: 18 + column * 24, y: 18 + row * 24, width: 24, height: 24))
    }
  }
}

func mark(_ context: CGContext, _ look: Look, from start: CGFloat, to end: CGFloat) {
  context.setLineJoin(.round)
  context.setLineCap(.round)
  context.setLineWidth(9)
  context.setStrokeColor(color(look.line))
  context.move(to: CGPoint(x: start, y: 72))
  for point in [CGPoint(x: 36, y: 72), CGPoint(x: 72, y: 36), CGPoint(x: end, y: 36)] {
    context.addLine(to: point)
  }
  context.strokePath()
  let circle = CGRect(x: 54 - 11.5, y: 54 - 11.5, width: 23, height: 23)
  context.setFillColor(color(look.station))
  context.fillEllipse(in: circle)
  context.setLineWidth(5)
  context.setStrokeColor(color(look.ring))
  context.strokeEllipse(in: circle)
}

func icon(_ path: String, _ size: Int, _ look: Look) {
  save(path, size, size, opaque: true) { context in
    context.scaleBy(x: CGFloat(size) / 72, y: CGFloat(size) / 72)
    context.translateBy(x: -18, y: -18)
    board(context, look, columns: 0...2, rows: 0...2)
    mark(context, look, from: 0, to: 108)
  }
}

let images = "app/ios/Runner/Assets.xcassets"
icon("\(images)/AppIcon.appiconset/icon.png", 1024, day)
icon("\(images)/AppIcon.appiconset/icon-dark.png", 1024, night)
icon("\(images)/AppIcon.appiconset/icon-tinted.png", 1024, tinted)
icon("store/play/icon.png", 512, day)

// Android before version 8 shows a picture and not the drawing.
for (density, size) in [("mdpi", 48), ("hdpi", 72), ("xhdpi", 96), ("xxhdpi", 144), ("xxxhdpi", 192)] {
  icon("app/android/app/src/main/res/mipmap-\(density)/ic_launcher.png", size, day)
}

let ink = Look(light: 0, dark: 0, line: day.line, ring: day.ring, station: 0xFFFFFF)
let paper = Look(light: 0, dark: 0, line: night.line, ring: 0xF1F5F9, station: 0x13212F)
for scale in 1...3 {
  for (name, look) in [("mark", ink), ("mark-dark", paper)] {
    let suffix = scale == 1 ? "" : "@\(scale)x"
    save("\(images)/LaunchImage.imageset/\(name)\(suffix).png", 160 * scale, 160 * scale, opaque: false) {
      context in
      context.scaleBy(x: CGFloat(160 * scale) / 72, y: CGFloat(160 * scale) / 72)
      context.translateBy(x: -18, y: -18)
      mark(context, look, from: 27, to: 81)
    }
  }
}

save("store/play/banner.png", 1024, 500, opaque: true) { context in
  context.scaleBy(x: 500 / 72, y: 500 / 72)
  context.translateBy(x: -18, y: -18)
  board(context, day, columns: -1...6, rows: 0...2)
  mark(context, day, from: -20, to: 200)
}
