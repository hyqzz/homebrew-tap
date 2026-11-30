class Isslow < Formula
  desc "Terminal system monitor for CPU/GPU clocks, temperatures and throttling"
  homepage "https://github.com/hyqzz/isSlow"
  url "https://github.com/hyqzz/isSlow/releases/download/v3.3.0/isslow-v3.3.0-linux-x86_64.tar.gz"
  sha256 "7bd409fdd762cd1c3b81a0ede904467bcd5f02d3a44dcfec26aae314d0b471a8"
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
