class Unifocl < Formula
  desc "Terminal-first Unity development companion"
  homepage "https://github.com/Kiankinakomochi/unifocl"
  version "3.20.5"
  url "https://github.com/Kiankinakomochi/unifocl/releases/download/v3.20.5/unifocl-3.20.5-macos-arm64.tar.gz"
  sha256 "2fc8c53cd78688d1f120a71168a634aae86132102d8c06941382adbed6ba1243"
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
