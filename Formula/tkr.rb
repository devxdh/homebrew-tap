class Tkr < Formula
  desc "Local DevTools for AI coding: compact noisy CLI output, review diffs, hand off sessions, and pack code"
  homepage "https://github.com/devxdh/tokrim"
  version "1.39.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.39.1/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "d7f414f836b47ec14f874011d28b53677625b769e2bf92f5987b163418b5d9d4"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.39.1/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "5287e119588ab52ebec854abba0eb99b59aedb3df4c538421cad187a972bc387"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.39.1/tkr-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8afb23c1c47a491900c8324c5645615ecd43f10c640ef51e09208ba1f7d5dfe5"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.39.1/tkr-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2b7ee0c29237f6cdd7c1bb81cb975254e4e3dbacfdc45aaa4105e124a0f62ee0"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
