import XCTest
import UIKit
@testable import YNSearch

@MainActor
final class HistoryLayoutTests: XCTestCase {
    override func setUp() {
        super.setUp()
        UserDefaults.standard.set(["a", "b"], forKey: "categories")
        UserDefaults.standard.removeObject(forKey: "histories")
    }
    override func tearDown() {
        UserDefaults.standard.removeObject(forKey: "categories")
        UserDefaults.standard.removeObject(forKey: "histories")
        super.tearDown()
    }

    func testClearButtonBelowScreenIsHittable() {
        UserDefaults.standard.set((0..<40).map { "h\($0)" }, forKey: "histories")
        let window = UIWindow(frame: CGRect(x: 0, y: 0, width: 390, height: 844))
        let v = YNSearchView(frame: CGRect(x: 0, y: 70, width: 390, height: 774))
        window.addSubview(v); window.isHidden = false
        v.ynSearchMainView.redrawSearchHistoryButtons()
        let b = v.ynSearchMainView.clearHistoryButton!
        XCTAssertGreaterThan(b.frame.minY, 844)
        v.ynScrollView.scrollRectToVisible(b.frame, animated: false)
        let p = b.convert(CGPoint(x: b.bounds.midX, y: b.bounds.midY), to: v)
        XCTAssertTrue(v.hitTest(p, with: nil) === b, "hit: \(String(describing: v.hitTest(p, with: nil)))")
    }

    func testHistoryDrawnAtInit() {
        UserDefaults.standard.set(["x", "y"], forKey: "histories")
        let v = YNSearchView(frame: CGRect(x: 0, y: 70, width: 390, height: 774))
        XCTAssertEqual(v.ynSearchMainView.ynSearchHistoryViews.count, 2)
    }

    func testClearButtonWithNoHistorySitsBelowLabel() {
        let v = YNSearchView(frame: CGRect(x: 0, y: 70, width: 390, height: 774))
        v.ynSearchMainView.redrawSearchHistoryButtons()
        XCTAssertGreaterThanOrEqual(v.ynSearchMainView.clearHistoryButton.frame.minY, v.ynSearchMainView.searchHistoryLabel.frame.maxY)
    }
}
