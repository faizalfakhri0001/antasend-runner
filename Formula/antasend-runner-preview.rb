class AntasendRunnerPreview < Formula
  desc "Antasend CLI Runner for HTTP, TestPilot and MCP"
  homepage "https://github.com/faizalfakhri0001/antasend-runner"
  version "2.0.0-alpha.11"

  on_arm do
    url "https://github.com/faizalfakhri0001/antasend-runner/releases/download/antasend-runner-v2.0.0-alpha.11/antasend-runner-mac-arm64.tar.gz"
    sha256 "b5bc6a7882cdde41b0eff55db5e55a2e2ee9e4c21ae6019b299ca3972caef4f5"
  end
  on_intel do
    url "https://github.com/faizalfakhri0001/antasend-runner/releases/download/antasend-runner-v2.0.0-alpha.11/antasend-runner-mac-amd64.tar.gz"
    sha256 "ae00c38ae44a0a55d1e134cf53c6d0a729745f030157accb691482f7cc84492f"
  end

  depends_on :macos
  conflicts_with "antasend-runner", because: "both install the antasend-runner executable"

  def install
    bin.install "antasend-runner"
  end

  test do
    assert_equal "antasend-runner #{version}", shell_output("#{bin}/antasend-runner --version").strip
  end
end
