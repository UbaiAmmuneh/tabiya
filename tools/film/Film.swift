import XCTest

/// Shows the app the way a new learner meets it, for the recording that Apple's review asks for.
/// It works on the real app through what a screen reader sees, and changes what the app has saved.
final class Film: XCTestCase {
  let app = XCUIApplication(bundleIdentifier: "com.ubai.tabiya")
  var solutions: [String: [String]] = [:]

  override func setUp() {
    continueAfterFailure = false
    let file = Bundle(for: Film.self).url(forResource: "puzzles", withExtension: "txt")!
    for line in try! String(contentsOf: file, encoding: .utf8).split(separator: "\n") {
      let words = line.split(separator: " ").map(String.init)
      solutions[words[0]] = Array(words.dropFirst())
    }
  }

  /// What has this label, or one that starts with it.
  func find(_ label: String, starts: Bool = false) -> XCUIElement {
    let test = starts ? "label BEGINSWITH %@" : "label == %@"
    return app.descendants(matching: .any).matching(NSPredicate(format: test, label)).firstMatch
  }

  func pause(_ seconds: Double) { Thread.sleep(forTimeInterval: seconds) }

  func tap(_ label: String, starts: Bool = false, wait: Double = 15, after: Double = 1.2) {
    let element = find(label, starts: starts)
    XCTAssert(element.waitForExistence(timeout: wait), "never appeared: \(label)")
    element.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.5)).tap()
    pause(after)
  }

  func square(_ name: String) -> XCUIElement { find("\(name), ", starts: true) }

  func move(_ uci: String, after: Double = 1.5) {
    XCTAssert(square(String(uci.prefix(2))).waitForExistence(timeout: 15), "no board for \(uci)")
    square(String(uci.prefix(2))).coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.5)).tap()
    pause(0.4)
    square(String(uci.dropFirst(2).prefix(2))).coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.5)).tap()
    pause(after)
  }

  /// Writes down what is on the screen, to find out what a label is called.
  func look(_ name: String) {
    let lines = app.debugDescription.split(separator: "\n").filter { $0.contains("label: ") && !$0.contains(", empty'") }
    let words = lines.compactMap { line -> String? in
      guard let from = line.range(of: "label: '") else { return nil }
      return String(line[from.upperBound...].prefix(90))
    }
    print("LOOK \(name): " + words.joined(separator: " | "))
  }

  override func record(_ issue: XCTIssue) { look("FAILED"); super.record(issue) }

  func tab(_ name: String) {
    let element = app.descendants(matching: .any)
      .matching(NSPredicate(format: "label == %@ OR label BEGINSWITH %@", name, "\(name)\n")).allElementsBoundByIndex.last!
    element.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.5)).tap()
    pause(1.5)
  }

  func solvePuzzle() {
    pause(2.5)
    var board = ""
    for rank in 1...8 {
      for file in "abcdefgh" {
        let words = square("\(file)\(rank)").label.replacingOccurrences(of: ", marked", with: "").split(separator: " ")
        guard words.count == 3 else { board += "."; continue }
        let letter = words[2] == "knight" ? "n" : String(words[2].prefix(1))
        board += words[1] == "White" ? letter.uppercased() : letter
      }
    }
    guard let moves = solutions[board] else { return XCTFail("no such puzzle: \(board)") }
    for i in stride(from: 0, to: moves.count, by: 2) { move(moves[i], after: 2.2) }
  }

  /// Taps the first of these labels that shows up.
  func tapAny(_ labels: [String], after: Double = 1.6) {
    let end = Date().addingTimeInterval(15)
    while Date() < end {
      for label in labels where find(label).exists { return tap(label, after: after) }
      pause(0.2)
    }
    XCTFail("none of \(labels)")
  }

  /// Plays a move against the computer and waits for the answer. The coach may warn first.
  func playMove(_ uci: String) {
    XCTAssert(find("Your move", starts: true).waitForExistence(timeout: 20), "not our turn for \(uci)")
    move(uci, after: 1)
    let end = Date().addingTimeInterval(20)
    while Date() < end {
      if find("Play it anyway").exists { pause(2); tap("Play it anyway") }
      if find("\(uci.prefix(2)), empty").exists && find("Your move", starts: true).exists { break }
      pause(0.2)
    }
    pause(1)
  }

  func open() {
    let home = XCUIApplication(bundleIdentifier: "com.apple.springboard")
    app.terminate()
    XCUIDevice.shared.press(.home)
    pause(1.5)
    let icon = home.icons["Tabiya"].firstMatch
    for _ in 0..<8 where !icon.isHittable { home.swipeLeft(); pause(0.5) }
    pause(1)
    if icon.isHittable { icon.tap() } else { app.activate() }
    pause(3)
  }

  func welcome() {
    tap("I know the rules", starts: true)
    tap("Play better", starts: true)
    tap("5 minutes", starts: true, after: 2)
    tap("Learn these")
    tap("Start without the test", after: 3)
  }

  func opening() {
    tab("Openings")
    tap("Italian Game", starts: true, after: 2.5)
    tap("Learn the first line", after: 2.5)
    tap("Start", after: 2)
    for uci in ["e2e4", "g1f3", "f1c4", "c2c3", "d2d3"] { move(uci, after: 2.6) }
    tap("Close", after: 2)
    tap("2 more replies to learn", after: 1)
    look("replies")
    pause(2)
    tap("Back", after: 1.5)
    if find("Learn the first line").exists { tap("Back") }
  }

  func lesson() {
    tab("Learn")
    look("learn")
    tap("Start the lesson", after: 3.5)
    look("lesson")
    tapAny(["Continue", "Next"], after: 3.5)
    tapAny(["Continue", "Next"], after: 2)
    for name in ["d5", "h4"] { square(name).tap(); pause(1.2) }
    pause(1.5)
    look("found")
    tapAny(["Continue", "Next"], after: 1.5)
    square("b4").tap()
    pause(2.5)
    tapAny(["Continue", "Next"], after: 2)
    tap("No, a pawn takes back", after: 3)
    look("end of lesson")
    tapAny(["Continue"], after: 2.5)
    tapAny(["Finish", "Close"], after: 2)
  }

  func puzzles() {
    look("before puzzles")
    for _ in 0..<4 where !(find("Puzzles", starts: true).exists && find("Puzzles", starts: true).isHittable) { app.swipeUp(); pause(0.8) }
    tap("Puzzles", starts: true, after: 2)
    look("puzzles")
    tap("Mixed", starts: true, after: 1)
    solvePuzzle()
    look("solved")
    tapAny(["Next puzzle", "See the result"], after: 1)
    solvePuzzle()
    tap("Close", after: 1.5)
    look("after puzzles")
    if find("Back").exists { tap("Back") }
  }

  func game() {
    tab("Play")
    look("play")
    tap("White")
    tap("Start the game", after: 2)
    for uci in ["e2e4", "g1f3", "a2a4"] { playMove(uci) }
    look("game")
    pause(1)
    tap("Close", after: 2)
    look("after game")
  }

  func analysis() {
    tab("Analyse")
    tap("Start from the first move", starts: true, after: 2)
    move("e2e4", after: 2)
    look("analysis")
    tap("Engine", after: 5)
    look("engine")
    tap("Close", after: 2)
    look("after analysis")
  }

  func settings() {
    tab("Today")
    tap("Settings", after: 2)
    look("settings")
    tap("Language", starts: true, after: 2)
    tap("Français", starts: true, after: 2.5)
    look("french")
    tap("English", starts: true, after: 2)
    tap("Back", after: 1.5)
    for _ in 0..<3 where !(find("About Tabiya", starts: true).exists && find("About Tabiya", starts: true).isHittable) { app.swipeUp(); pause(0.8) }
    tap("About Tabiya", starts: true, after: 4)
    look("about")
  }

  /// The whole film.
  func testFilm() { open(); welcome(); opening(); lesson(); puzzles(); game(); analysis(); settings() }

  /// Parts of it, to try them on the simulator after the first run has been answered.
  func testReplies() { open(); opening() }
  func testLearn() { open(); lesson(); puzzles() }
  func testGame() { open(); game() }
  func testEnd() { open(); analysis(); settings() }
}
