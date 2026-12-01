class Isslow < Formula
  desc "Terminal monitor for comparing load, real clocks, temperatures and processes"
  homepage "https://github.com/hyqzz/isSlow"
  url "https://github.com/hyqzz/isSlow/releases/download/v3.3.1/isslow-v3.3.1-linux-x86_64.tar.gz"
  sha256 "5f5d3978efc261be6c47293eb734c0e4144bee538218ac6260ec7998612ebd5d"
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
