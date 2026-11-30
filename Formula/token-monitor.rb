class TokenMonitor < Formula
  desc "Native terminal dashboard for AI subscriptions, quotas, and token ledgers"
  homepage "https://github.com/xzy9565/token-monitor"
  version "0.2.16"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/xzy9565/token-monitor/releases/download/v0.2.16/token-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "f1942fab178659fbfc58de0a50e1df2872c205409c03d21925083db9f9665b57"
    else
      url "https://github.com/xzy9565/token-monitor/releases/download/v0.2.16/token-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "49f1aa52d2a33266814e76e0545d129c15408e5b9075147ddf28f4fb506e8d6e"
    end
  elsif OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/xzy9565/token-monitor/releases/download/v0.2.16/token-monitor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "edda4885e6fa66c846a397f1358c98648c77722a1e04e1fdc2995659d0642da6"
    end
  end

  def install
    bin.install "token-monitor"
  end

  test do
    assert_match "token-monitor", shell_output("#{bin}/token-monitor --help")
  end
end
