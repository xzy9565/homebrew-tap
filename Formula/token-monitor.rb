class TokenMonitor < Formula
  desc "Native terminal dashboard for AI subscriptions, quotas, and token ledgers"
  homepage "https://github.com/xzy9565/token-monitor"
  version "0.2.17"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/xzy9565/token-monitor/releases/download/v0.2.17/token-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "f720c65c37d084eefc4a698122b01fcf52f655353de8f8c25b281e233884a290"
    else
      url "https://github.com/xzy9565/token-monitor/releases/download/v0.2.17/token-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "68667dfda66d6a522c2e4dca9e58350d3d634de6165aae94b63df7753e2a08a8"
    end
  elsif OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/xzy9565/token-monitor/releases/download/v0.2.17/token-monitor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e93a66b57bdaef0715abcaf77a5342add81dfb4d439247d232460ed77f3116e0"
    end
  end

  def install
    bin.install "token-monitor"
  end

  test do
    assert_match "token-monitor", shell_output("#{bin}/token-monitor --help")
  end
end
