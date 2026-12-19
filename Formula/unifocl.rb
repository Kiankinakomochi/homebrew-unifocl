class Unifocl < Formula
  desc "Terminal-first Unity development companion"
  homepage "https://github.com/Kiankinakomochi/unifocl"
  version "3.20.2"
  url "https://github.com/Kiankinakomochi/unifocl/releases/download/v3.20.2/unifocl-3.20.2-macos-arm64.tar.gz"
  sha256 "cce88ff9890d07f9d27cd581f57f34248ae8fdd8d46f61241d22ca25f3d747ea"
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
