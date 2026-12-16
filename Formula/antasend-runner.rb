class AntasendRunner < Formula
  desc "Unified Antasend v2 CLI Runner (HTTP, TestPilot Web/Mobile, MCP bridge)"
  homepage "https://github.com/faizalfakhri0001/antasend-runner"
  version "2.0.0-alpha.1"
  url "https://github.com/faizalfakhri0001/antasend-runner/releases/download/antasend-runner-v2.0.0-alpha.1/antasend-runner-mac-arm64.tar.gz"
  sha256 "c5d40f7ce06b3ad7ba230b52e469944922e60f0013dafe27f4ac3c9feded25da"

  def install
    bin.install "antasend-runner"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/antasend-runner --version")
  end
end
