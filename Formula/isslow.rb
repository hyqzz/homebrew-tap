class Isslow < Formula
  desc "Terminal monitor for comparing load, real clocks, temperatures and processes"
  homepage "https://github.com/hyqzz/isSlow"
  url "https://github.com/hyqzz/isSlow/releases/download/v3.3.2/isslow-v3.3.2-linux-x86_64.tar.gz"
  sha256 "5d638d9417de2f67d95671aa279e808eef1dd8b10c998e5e1816e706407d9ece"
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
