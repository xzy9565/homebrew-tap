class TokenMonitor < Formula
  desc "Native terminal dashboard for AI subscriptions, quotas, and token ledgers"
  homepage "https://github.com/xzy9565/token-monitor"
  version "0.2.20"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/xzy9565/token-monitor/releases/download/v0.2.20/token-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "c2d678ba5a06bd41c7064fcbfcdc83e04b5abc4e38f2e796f0fbc23d0eddc5c2"
    else
      url "https://github.com/xzy9565/token-monitor/releases/download/v0.2.20/token-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "2734c1d471cde97ed3d36107aecf8f024294f4fbfeb201faa0742efe882778d4"
    end
  elsif OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/xzy9565/token-monitor/releases/download/v0.2.20/token-monitor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0e7e0567b420906c53c223d3f7417a1285b3e5a8595d580d44076e1ce8138204"
    end
  end

  def install
    bin.install "token-monitor"
  end

  test do
    assert_match "token-monitor", shell_output("#{bin}/token-monitor --help")
  end
end
