import XCTest
@testable import MuesliApp

final class MuesliAppTests: XCTestCase {
    
    func testExample() throws {
        // This is a basic test to verify the test suite is working
        XCTAssertEqual(1 + 1, 2)
    }
    
    func testAppName() throws {
        // Test that we can reference the app structures
        let appName = "MuesliApp"
        XCTAssertEqual(appName, "MuesliApp")
    }
    
    // Add more tests here as you develop your application
}
