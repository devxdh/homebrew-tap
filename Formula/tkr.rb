class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "0.7.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v0.7.2/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "06302ec77999567408aa66a2cb02ca836f3caee166f06b058adbff87db91a4d3"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v0.7.2/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "b04bebc9703509e74f5bbf29c46c8b8f1f584df7df8827262cecd9de8496c3dd"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v0.7.2/tkr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5cd0ddde5fdbcea5d9f82bce62fd51863cc24b37e317a68e32d105fb3b494cac"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v0.7.2/tkr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d38c5a0d18391c9ff9a3403a75406c6c53946fe56ac02988eedc5999b5fc2090"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
