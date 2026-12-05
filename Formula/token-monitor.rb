class TokenMonitor < Formula
  desc "Native terminal dashboard for AI subscriptions, quotas, and token ledgers"
  homepage "https://github.com/xzy9565/token-monitor"
  version "0.2.19"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/xzy9565/token-monitor/releases/download/v0.2.19/token-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "3f7cf6132594e5d556042f1112e6fb9efeaebd45403546b0db1360bf995a470f"
    else
      url "https://github.com/xzy9565/token-monitor/releases/download/v0.2.19/token-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "492fa3ac56168226dcabb27a3da497dfedc8269a1621b03987e4a4d429933b93"
    end
  elsif OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/xzy9565/token-monitor/releases/download/v0.2.19/token-monitor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d9d4fc155d81e66772ed95ad3417b878a5fd3470f1f24444d7183418c1fc4961"
    end
  end

  def install
    bin.install "token-monitor"
  end

  test do
    assert_match "token-monitor", shell_output("#{bin}/token-monitor --help")
  end
end
