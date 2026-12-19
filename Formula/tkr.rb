class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.0.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.0.0/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "f7ba72edaf47d032fa45fe86361976d58d7de532a080615f13fcc69684b168b1"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.0.0/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "c684aba3f86cafff1e33d54586f7f3abe90e8bd39b7e2c07525ae8694687e4af"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.0.0/tkr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "65f248b45558f00f03c4b400fd76ed1f2a3fdb61afce1ddd45507a2a3fe300a6"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.0.0/tkr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "63e8714bd3c75d3aacc739d66d014492616c4ac4c536122c420c77d6cdc642ab"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
