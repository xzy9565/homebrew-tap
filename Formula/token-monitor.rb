class TokenMonitor < Formula
  desc "Native terminal dashboard for AI subscriptions, quotas, and token ledgers"
  homepage "https://github.com/xzy9565/token-monitor"
  version "0.2.22"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/xzy9565/token-monitor/releases/download/v0.2.22/token-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "6e6193e7a6371f2da6ea886bc66cc41daf49d808085f85c8991757f38dbd3bcd"
    else
      url "https://github.com/xzy9565/token-monitor/releases/download/v0.2.22/token-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "d5919ae3680b0b52d19a765d94a54d94ddf42c18f447c6c28a4016c6c86e4ae8"
    end
  elsif OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/xzy9565/token-monitor/releases/download/v0.2.22/token-monitor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b8f27c328abdd1839737990c04975f3352a46f662576905db60300cd0b27bf19"
    end
  end

  def install
    bin.install "token-monitor"
  end

  test do
    assert_match "token-monitor", shell_output("#{bin}/token-monitor --help")
  end
end
