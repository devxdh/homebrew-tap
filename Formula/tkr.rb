class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.11.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.11.1/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "36e5cd7956372ad71804cca8ee721928ae55481938da42b908982c44ba92dff9"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.11.1/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "05a649f52c68ae53b0e5f6039166ec59af2d5f61050bc3263540781baa9f71e8"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.11.1/tkr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1060ac8871b6f3392e5947cc1e9085c2639363e8af73b03d2a7960940e390ee4"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.11.1/tkr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6393c15b1b07e35507c075c75cb4447ebbc475f86d83a97a005308144b450213"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
