// Draws the icon, the launch picture and the two pictures Google Play asks for, and writes Android's drawings.
// Run it from the project's root: swift tools/make-icons.swift
//
// One line of the map comes in from the left, draws a knight and runs on to the right. A station is its eye, and
// a second line along the neck is its mane. The measures are those of Android's icon, which is 108 wide and shows
// the 72 in its middle.
import AppKit

struct Look {
  let ground, knight, mane: Int
}

let red = 0xC62A35, brightRed = 0xD5404A, ink = 0x16293D, white = 0xFFFFFF
let day = Look(ground: red, knight: white, mane: ink)
let night = Look(ground: ink, knight: white, mane: brightRed)
/// For the icon that iOS colours itself: only how bright each part is counts.
let tinted = Look(ground: 0x161616, knight: white, mane: 0x8A8A8A)

func color(_ hex: Int) -> CGColor {
  CGColor(
    srgbRed: CGFloat(hex >> 16 & 255) / 255, green: CGFloat(hex >> 8 & 255) / 255,
    blue: CGFloat(hex & 255) / 255, alpha: 1)
}

let width: CGFloat = 7.3

/// A line with a round bend at every corner, as a path and in the words of Android's drawings.
struct Line {
  let path = CGMutablePath()
  private(set) var words = ""

  /// Each corner comes with the radius of its bend.
  init(from start: (CGFloat, CGFloat), _ corners: [(CGFloat, CGFloat, CGFloat)], to end: (CGFloat, CGFloat)) {
    let points = [start] + corners.map { ($0.0, $0.1) } + [end]
    path.move(to: Line.place(start))
    words = "M" + Line.text(Line.place(start))
    for (i, corner) in corners.enumerated() {
      let (a, b, c) = (Line.place(points[i]), Line.place(points[i + 1]), Line.place(points[i + 2]))
      let radius = corner.2 * Line.size
      let (ax, ay, cx, cy) = (a.x - b.x, a.y - b.y, c.x - b.x, c.y - b.y)
      let (al, cl) = (hypot(ax, ay), hypot(cx, cy))
      let turn = acos((ax * cx + ay * cy) / al / cl)
      let back = radius / tan(turn / 2)
      let into = CGPoint(x: b.x + ax / al * back, y: b.y + ay / al * back)
      let out = CGPoint(x: b.x + cx / cl * back, y: b.y + cy / cl * back)
      let right = ax * cy - ay * cx < 0
      path.addLine(to: into)
      path.addArc(tangent1End: b, tangent2End: c, radius: radius)
      let r = Line.number(radius)
      words += "L\(Line.text(into))A\(r),\(r) 0 0 \(right ? 1 : 0) \(Line.text(out))"
    }
    path.addLine(to: Line.place(end))
    words += "L" + Line.text(Line.place(end))
  }

  /// The knight was drawn a little too large and too far to the left.
  static let size: CGFloat = 0.95
  static func place(_ p: (CGFloat, CGFloat)) -> CGPoint {
    CGPoint(x: 54 + (p.0 - 54) * size + 1.3, y: 54 + (p.1 - 54) * size + 0.7)
  }
  static func number(_ value: CGFloat) -> String { String(format: "%g", (Double(value) * 100).rounded() / 100) }
  static func text(_ p: CGPoint) -> String { "\(number(p.x)),\(number(p.y))" }
}

/// The knight, with its line running from `start` to `end`.
func knight(from start: CGFloat, to end: CGFloat) -> Line {
  Line(
    from: (start, 84),
    [
      (34, 84, 4.6), (53, 65, 4.6), (53, 57, 2), (49.5, 53.5, 1.5), (38, 65, 4.6), (32, 65, 3.5), (25, 58, 3.5),
      (25, 52, 4.6), (43, 34, 1), (43, 25, 0.5), (52, 34, 4.6), (56, 34, 4.6), (70, 48, 4.6), (70, 84, 4.6),
    ], to: (end, 84))
}

func mane(from top: CGFloat, to end: CGFloat) -> Line {
  Line(from: (60.2, top), [(60.2, 23.8, 4.6), (80.2, 43.8, 4.6), (80.2, 73.8, 4.6)], to: (end, 73.8))
}

let eye = Line.place((51, 44.5)), eyeSize: CGFloat = 3.6, eyeWidth: CGFloat = 2.8

func draw(_ context: CGContext, _ look: Look, _ knight: Line, _ mane: Line, cap: CGLineCap = .butt) {
  context.setLineJoin(.round)
  context.setLineCap(cap)
  context.setLineWidth(width)
  for (line, tone) in [(mane, look.mane), (knight, look.knight)] {
    context.setStrokeColor(color(tone))
    context.addPath(line.path)
    context.strokePath()
  }
  context.setLineWidth(eyeWidth)
  context.strokeEllipse(in: CGRect(x: eye.x - eyeSize, y: eye.y - eyeSize, width: 2 * eyeSize, height: 2 * eyeSize))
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

// Long enough for a phone that lets the icon slide about.
let (longKnight, longMane) = (knight(from: -20, to: 130), mane(from: -20, to: 130))

func icon(_ path: String, _ size: Int, _ look: Look) {
  save(path, size, size, opaque: true) { context in
    context.setFillColor(color(look.ground))
    context.fill(CGRect(x: 0, y: 0, width: size, height: size))
    context.scaleBy(x: CGFloat(size) / 72, y: CGFloat(size) / 72)
    context.translateBy(x: -18, y: -18)
    draw(context, look, longKnight, longMane)
  }
}

let images = "app/ios/Runner/Assets.xcassets"
icon("\(images)/AppIcon.appiconset/icon.png", 1024, day)
icon("\(images)/AppIcon.appiconset/icon-dark.png", 1024, night)
icon("\(images)/AppIcon.appiconset/icon-tinted.png", 1024, tinted)
icon("store/play/icon.png", 512, day)

// Android before version 8 shows a picture and not the drawing.
let res = "app/android/app/src/main/res"
for (density, size) in [("mdpi", 48), ("hdpi", 72), ("xhdpi", 96), ("xxhdpi", 144), ("xxxhdpi", 192)] {
  icon("\(res)/mipmap-\(density)/ic_launcher.png", size, day)
}

/// Writes one of Android's drawings. The colours are Android's words for them.
func drawing(
  _ name: String, _ comment: String, _ knight: Line, _ mane: Line?, knightColor: String, maneColor: String,
  size: CGFloat = 1
) {
  func stroke(_ words: String, _ color: String, _ width: CGFloat) -> String {
    """
        <path
            android:pathData="\(words)"
            android:strokeColor="\(color)"
            android:strokeLineCap="round"
            android:strokeLineJoin="round"
            android:strokeWidth="\(Line.number(width))" />

    """
  }
  let (r, d) = (Line.number(eyeSize), Line.number(2 * eyeSize))
  let circle = "M\(Line.number(eye.x - eyeSize)),\(Line.number(eye.y))a\(r),\(r) 0 1,0 \(d),0a\(r),\(r) 0 1,0 -\(d),0z"
  let text = """
    <?xml version="1.0" encoding="utf-8"?>
    <!-- \(comment) Written by tools/make-icons.swift. -->
    <vector xmlns:android="http://schemas.android.com/apk/res/android"
        android:width="108dp"
        android:height="108dp"
        android:viewportWidth="108"
        android:viewportHeight="108">
        <group android:pivotX="54" android:pivotY="54" android:scaleX="\(Line.number(size))" android:scaleY="\(Line.number(size))">
    \(mane.map { stroke($0.words, maneColor, width) } ?? "")\(stroke(knight.words, knightColor, width))\(stroke(circle, knightColor, eyeWidth))    </group>
    </vector>

    """
  try! text.write(toFile: "\(res)/drawable/\(name).xml", atomically: true, encoding: .utf8)
}

func hex(_ value: Int) -> String { String(format: "#%06X", value) }
drawing(
  "ic_launcher_knight", "A line that draws a knight.", longKnight, longMane, knightColor: hex(day.knight),
  maneColor: hex(day.mane))
drawing(
  "ic_launcher_plain", "The knight in one colour, for icons that follow the wallpaper.", longKnight, nil,
  knightColor: "#FFFFFF", maneColor: "")

// While the app starts the lines end within the picture. Android cuts off what is more than 36 from the middle.
let (shortKnight, shortMane) = (knight(from: 28, to: 78), mane(from: 19, to: 88))
drawing(
  "ic_mark", "The knight without a ground, for the moment in which the app starts.", shortKnight, shortMane,
  knightColor: "@color/ink", maneColor: "@color/line", size: 0.8)
for scale in 1...3 {
  for (name, look) in [
    ("mark", Look(ground: 0, knight: ink, mane: red)), ("mark-dark", Look(ground: 0, knight: 0xF1F5F9, mane: brightRed)),
  ] {
    let suffix = scale == 1 ? "" : "@\(scale)x"
    save("\(images)/LaunchImage.imageset/\(name)\(suffix).png", 160 * scale, 160 * scale, opaque: false) {
      context in
      context.scaleBy(x: CGFloat(160 * scale) / 90, y: CGFloat(160 * scale) / 90)
      context.translateBy(x: -12.2, y: -7)
      draw(context, look, shortKnight, shortMane, cap: .round)
    }
  }
}

save("store/play/banner.png", 1024, 500, opaque: true) { context in
  context.setFillColor(color(day.ground))
  context.fill(CGRect(x: 0, y: 0, width: 1024, height: 500))
  context.scaleBy(x: 500 / 72, y: 500 / 72)
  context.translateBy(x: 36 * 1024 / 500 - 54, y: -18)
  draw(context, day, knight(from: -60, to: 200), mane(from: -20, to: 200))
}
