class TokenMonitor < Formula
  desc "Native terminal dashboard for AI subscriptions, quotas, and token ledgers"
  homepage "https://github.com/xzy9565/token-monitor"
  version "0.2.21"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/xzy9565/token-monitor/releases/download/v0.2.21/token-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "b6e9ef7c2f1e94424b6c0ed1cf7d839c292d99dff1e5912631b8be92217a742d"
    else
      url "https://github.com/xzy9565/token-monitor/releases/download/v0.2.21/token-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "7eeb0739a5a56e358aaecc251ae4411246d8e05c5ab3b1bb52d213c2084d8807"
    end
  elsif OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/xzy9565/token-monitor/releases/download/v0.2.21/token-monitor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8838484125dee4607ab1daef56cd0826a0d0889768e8103d6c0afe14c52b0b11"
    end
  end

  def install
    bin.install "token-monitor"
  end

  test do
    assert_match "token-monitor", shell_output("#{bin}/token-monitor --help")
  end
end
