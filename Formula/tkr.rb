class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.13.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.13.0/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "3b19172c23ae5868cf4c672c62f7f54d480dd8dc00449467d0afd1378082819d"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.13.0/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "7595804946d516966a74e066b0ae7341e73341d8f77a97f5166bfb47f23cff75"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.13.0/tkr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "154bd40d025f37c17b2719f253b050f1b900dede9aa6fa407d1a882d080acbd9"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.13.0/tkr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7fcfb805f160c4874605217a81e0cc576f7564f5a9e53250efc6fbed8b4116f3"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
