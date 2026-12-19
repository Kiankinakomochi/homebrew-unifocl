class Unifocl < Formula
  desc "Terminal-first Unity development companion"
  homepage "https://github.com/Kiankinakomochi/unifocl"
  version "3.20.3"
  url "https://github.com/Kiankinakomochi/unifocl/releases/download/v3.20.3/unifocl-3.20.3-macos-arm64.tar.gz"
  sha256 "ecf483f408e99c83c305e6457eee320e02f82c8a29570a437d600be2b01f2cb1"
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
