class Isslow < Formula
  desc "Terminal monitor for comparing load, real clocks, temperatures and processes"
  homepage "https://github.com/hyqzz/isSlow"
  url "https://github.com/hyqzz/isSlow/releases/download/v3.3.4/isslow-v3.3.4-linux-x86_64.tar.gz"
  sha256 "b45794a6064793c63b0c604d0d1eab86429d100d43dff29d30e8e75d2b5ef9ec"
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
