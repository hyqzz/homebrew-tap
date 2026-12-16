class Isslow < Formula
  desc "Terminal monitor for comparing load, real clocks, temperatures and processes"
  homepage "https://github.com/hyqzz/isSlow"
  url "https://github.com/hyqzz/isSlow/releases/download/v3.3.3/isslow-v3.3.3-linux-x86_64.tar.gz"
  sha256 "9313e4e65800ca6572f3bfe801ccf5142ad855bd0774d3d31f8d9cd5e58c603f"
  license "MIT"

  depends_on :linux
  depends_on "powershell"

  def install
    libexec.install "isslow.ps1", "cpu-turbo.json"
    bin.install "isslow"
  end

  test do
    assert_match "isSlow #{version}", shell_output("#{bin}/isslow -Version")
  end
end
