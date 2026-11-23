class Unifocl < Formula
  desc "Terminal-first Unity development companion"
  homepage "https://github.com/Kiankinakomochi/unifocl"
  version "3.19.1"
  url "https://github.com/Kiankinakomochi/unifocl/releases/download/v3.19.1/unifocl-3.19.1-macos-arm64.tar.gz"
  sha256 "4c6bb760f77fc8baddda7c2b4fb176728d23a042bbec5c0552adf658077bd657"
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
