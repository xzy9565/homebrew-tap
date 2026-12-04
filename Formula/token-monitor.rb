class TokenMonitor < Formula
  desc "Native terminal dashboard for AI subscriptions, quotas, and token ledgers"
  homepage "https://github.com/xzy9565/token-monitor"
  version "0.2.18"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/xzy9565/token-monitor/releases/download/v0.2.18/token-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "f7c8cd0836908cf47a4a18e2779dda50874ff35f2c3cbab744952cb90fe37025"
    else
      url "https://github.com/xzy9565/token-monitor/releases/download/v0.2.18/token-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "d27a784d43288dc498e5452d7dbc7ea1b8550c4413956bb544d83a8d8d2a2a7e"
    end
  elsif OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/xzy9565/token-monitor/releases/download/v0.2.18/token-monitor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "217e8a1b89f8211a1b9d39ee8ba4fa5581855cb9622489d3bd878cef5e893dc2"
    end
  end

  def install
    bin.install "token-monitor"
  end

  test do
    assert_match "token-monitor", shell_output("#{bin}/token-monitor --help")
  end
end
