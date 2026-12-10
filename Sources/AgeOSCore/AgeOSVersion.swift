/// The one version string the CLI, the MCP server and the app report.
///
/// It must equal `MARKETING_VERSION` in `apps/AgeOS/project.yml`; a test fails
/// when the two drift, so a release bump has to touch both.
public enum AgeOSVersion {
    public static let current = "0.3.1"
}
