class AntasendRunner < Formula
  desc "Unified Antasend v2 CLI Runner (HTTP, TestPilot Web/Mobile, MCP bridge)"
  homepage "https://github.com/faizalfakhri0001/antasend-runner"
  version "2.0.0-alpha.10"
  if Hardware::CPU.arm?
    url "https://github.com/faizalfakhri0001/antasend-runner/releases/download/antasend-runner-v2.0.0-alpha.10/antasend-runner-mac-arm64.tar.gz"
    sha256 "a7823ad158d4a6b640c8fb5ad26c055e9dc9f1f0e9883e0823097018c2119cdc"
  else
    url "https://github.com/faizalfakhri0001/antasend-runner/releases/download/antasend-runner-v2.0.0-alpha.10/antasend-runner-mac-amd64.tar.gz"
    sha256 "48f2ee6e23266e6f0ef9667819af5d49c11247d90fa606db37769ff4c5a3cb8d"
  end

  def install
    bin.install "antasend-runner"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/antasend-runner --version")
  end
end
