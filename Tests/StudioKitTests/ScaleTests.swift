import XCTest
@testable import StudioKit
final class ScaleTests: XCTestCase {
    func testClamp() { XCTAssertEqual(Scale.unit(-2), 0); XCTAssertEqual(Scale.unit(2), 1) }
    func testInvalid() { XCTAssertEqual(Scale.unit(.nan), 0); XCTAssertEqual(Scale.time(.infinity), "0:00") }
    func testEmpty() { XCTAssertNil(Scale.index(at: 1, count: 0)) }
    func testBoundary() { XCTAssertEqual(Scale.index(at: 1, count: 7), 6); XCTAssertEqual(Scale.index(at: 0.5, count: 4), 2) }
    func testClock() { XCTAssertEqual(Scale.time(59.99), "0:59"); XCTAssertEqual(Scale.time(60), "1:00") }
}
