// Puts the pictures of the store pages together, from the pictures the app's tests keep of every screen.
// Run it from the project's root: swift tools/make-store-pictures.swift
//
// One white line runs through all of them, with a station above every screen: side by side, as the
// stores show them, they are one line of the map.
import AppKit

struct Page {
  let words: String
  let phone: String
  var tabletWords: String?
  let tablet: String?
  let color: Int
}

let pages = [
  Page(words: "Every move with its reason", phone: "lesson_light", tablet: "tablet_upright_line", color: 0xC62A35),
  Page(words: "Openings, line by line", phone: "map_light", tablet: "tablet_upright_course", color: 0x16293D),
  Page(words: "Know every answer", phone: "replies_idea", tablet: nil, color: 0x7C4A2D),
  Page(words: "Quizzes that make it stay", phone: "quiz_why_answered_light", tablet: nil, color: 0x6B3FA8),
  Page(
    words: "A coach at your side", phone: "game_warning_light", tabletWords: "Twenty levels to play",
    tablet: "tablet_upright_play", color: 0x17794A),
  Page(words: "Lessons from the first move", phone: "learn_light", tablet: "tablet_upright_learn", color: 0x1C5FB8),
  Page(words: "Puzzles that suit you", phone: "puzzle_light", tablet: nil, color: 0xA62C6E),
  Page(words: "Analyse any position", phone: "analysis_engine_light", tablet: "tablet_upright_analysis", color: 0x0F7F86),
  Page(words: "See what you remember", phone: "progress_light", tablet: nil, color: 0x52667A),
]

func color(_ hex: Int) -> CGColor {
  CGColor(
    srgbRed: CGFloat(hex >> 16 & 255) / 255, green: CGFloat(hex >> 8 & 255) / 255,
    blue: CGFloat(hex & 255) / 255, alpha: 1)
}

CTFontManagerRegisterFontsForURL(
  URL(fileURLWithPath: "app/assets/fonts/Barlow-Bold.ttf") as CFURL, .process, nil)

func picture(_ words: String, _ page: Page, _ screen: String, _ path: String, _ width: Int, _ height: Int, unit: CGFloat) {
  let context = CGContext(
    data: nil, width: width, height: height, bitsPerComponent: 8, bytesPerRow: 0,
    space: CGColorSpace(name: CGColorSpace.sRGB)!, bitmapInfo: CGImageAlphaInfo.noneSkipLast.rawValue)!
  let w = CGFloat(width), h = CGFloat(height), u = unit
  context.setFillColor(color(page.color))
  context.fill(CGRect(x: 0, y: 0, width: w, height: h))

  let text = NSAttributedString(
    string: words,
    attributes: [
      .font: NSFont(name: "Barlow-Bold", size: 88 * u)!, .foregroundColor: NSColor.white,
    ])
  let line = CTLineCreateWithAttributedString(text)
  let bounds = CTLineGetBoundsWithOptions(line, .useOpticalBounds)
  precondition(bounds.width < w - 80 * u, "\(words) is too long for \(path)")
  context.textPosition = CGPoint(x: (w - bounds.width) / 2, y: h - 190 * u)
  CTLineDraw(line, context)

  let rail = h - 310 * u
  context.setStrokeColor(.white)
  context.setLineWidth(22 * u)
  context.move(to: CGPoint(x: 0, y: rail))
  context.addLine(to: CGPoint(x: w, y: rail))
  context.strokePath()
  let station = CGRect(x: w / 2 - 34 * u, y: rail - 34 * u, width: 68 * u, height: 68 * u)
  context.setFillColor(color(page.color))
  context.fillEllipse(in: station)
  context.strokeEllipse(in: station)

  let source = CGImageSourceCreateWithURL(
    URL(fileURLWithPath: "app/test/screens/\(screen).png") as CFURL, nil)!
  let whole = CGImageSourceCreateImageAtIndex(source, 0, nil)!
  // A page kept in its full length is cut off where a phone would end.
  let image = whole.cropping(
    to: CGRect(x: 0, y: 0, width: whole.width, height: min(whole.height, whole.width * 844 / 390)))!
  // As large as fits between the line and the lower edge.
  let room = CGSize(width: w - 160 * u, height: h - 430 * u - 70 * u)
  let scale = min(room.width / CGFloat(image.width), room.height / CGFloat(image.height))
  let size = CGSize(width: CGFloat(image.width) * scale, height: CGFloat(image.height) * scale)
  let place = CGRect(x: (w - size.width) / 2, y: h - 430 * u - size.height, width: size.width, height: size.height)
  context.addPath(CGPath(roundedRect: place, cornerWidth: 44 * u, cornerHeight: 44 * u, transform: nil))
  context.clip()
  context.interpolationQuality = .high
  context.draw(image, in: place)

  let png = NSBitmapImageRep(cgImage: context.makeImage()!).representation(using: .png, properties: [:])!
  try! png.write(to: URL(fileURLWithPath: path))
}

for (number, page) in pages.enumerated() {
  picture(page.words, page, page.phone, "store/apple/iphone-\(number + 1).png", 1320, 2868, unit: 1)
  // The App Store asks for the medium size and takes the large one too.
  picture(page.words, page, page.phone, "store/apple/iphone-medium-\(number + 1).png", 1206, 2622, unit: 1206 / 1320)
  // Google Play shows at most eight.
  if number < 8 {
    picture(page.words, page, page.phone, "store/play/phone-\(number + 1).png", 1080, 1920, unit: 0.72)
  }
}
for (number, page) in pages.filter({ $0.tablet != nil }).enumerated() {
  picture(page.tabletWords ?? page.words, page, page.tablet!, "store/apple/ipad-\(number + 1).png", 2064, 2752, unit: 1.2)
  picture(page.tabletWords ?? page.words, page, page.tablet!, "store/play/tablet-\(number + 1).png", 1620, 2880, unit: 1.1)
}
