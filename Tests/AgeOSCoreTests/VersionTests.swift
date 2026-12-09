import Foundation
import Testing
@testable import AgeOSCore

@Suite("One version across CLI, MCP server and app")
struct VersionTests {
    @Test func matchesTheAppMarketingVersion() throws {
        let projectYml = URL(fileURLWithPath: #filePath)
            .deletingLastPathComponent().deletingLastPathComponent().deletingLastPathComponent()
            .appendingPathComponent("apps/AgeOS/project.yml")
        let text = try String(contentsOf: projectYml, encoding: .utf8)
        #expect(text.contains("MARKETING_VERSION: \"\(AgeOSVersion.current)\""),
                "AgeOSVersion.current (\(AgeOSVersion.current)) differs from MARKETING_VERSION in apps/AgeOS/project.yml")
    }
}
