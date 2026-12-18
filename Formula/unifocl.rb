class Unifocl < Formula
  desc "Terminal-first Unity development companion"
  homepage "https://github.com/Kiankinakomochi/unifocl"
  version "3.20.0"
  url "https://github.com/Kiankinakomochi/unifocl/releases/download/v3.20.0/unifocl-3.20.0-macos-arm64.tar.gz"
  sha256 "3744cde67bc8aa56f7e1ae6d2301728983a23c7d62436ce474f2d09a8d81dd51"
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
