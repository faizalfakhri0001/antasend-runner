class ApiPilotRunner < Formula
  desc "Local runner agent for API Pilot"
  homepage "https://github.com/faizalfakhri0001/antasend-runner"
  version "1.5.1"
  if Hardware::CPU.arm?
    url "https://github.com/faizalfakhri0001/antasend-runner/releases/download/api-pilot-runner-v1.5.1/api-pilot-runner-mac-arm64.tar.gz"
    sha256 "6bc717199c990b6587f5beea9a0dfdd3e7f4e7492bad7ff9b1f8d9e22a178499"
  else
    url "https://github.com/faizalfakhri0001/antasend-runner/releases/download/api-pilot-runner-v1.5.1/api-pilot-runner-mac-amd64.tar.gz"
    sha256 "b1090d616b393ca48f9d65f64ea845a4fcee2956736ba08ba3a8b94023401b17"
  end

  def install
    bin.install "api-pilot-runner"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/api-pilot-runner version")
  end
end
