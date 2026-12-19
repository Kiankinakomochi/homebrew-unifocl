class Unifocl < Formula
  desc "Terminal-first Unity development companion"
  homepage "https://github.com/Kiankinakomochi/unifocl"
  version "3.20.1"
  url "https://github.com/Kiankinakomochi/unifocl/releases/download/v3.20.1/unifocl-3.20.1-macos-arm64.tar.gz"
  sha256 "ad2abf185d31293af6f160e29029b963b017dd5fae5f2ce19aa00f1132b7f72f"
  license "Apache-2.0"

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"unifocl"
  end

  test do
    output = shell_output("#{bin}/unifocl exec \"/version\" --agentic --format json")
    assert_match '"status":"success"', output
  end
end
