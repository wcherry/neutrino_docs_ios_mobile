import NeutrinoAudit
import XCTest

/// The system's accessibility checks over the real app, at the usual and the largest text size.
@MainActor
final class AccessibilityAuditTests: XCTestCase {

    func test1SignedOutScreens() throws {
        let audit = AccessibilityAudit(self)
        for size in AccessibilityAudit.TextSize.allCases { try audit.signedOutScreens(size) }
        audit.finish()
    }

    func test2SignedInScreens() throws {
        let audit = AccessibilityAudit(self, prefix: "ndoc", server: try AccessibilityAudit.server())
        try audit.signedInScreens(tabs: ["Home", "Recent", "Search", "Favorites", "Shared", "Offline", "Settings"])
        audit.finish()
    }
}
