class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.17.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.17.0/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "af1aeb631a89c10af480a8e707f03d05c226434c0f4cc01eb0bc821336e83cd7"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.17.0/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "dc79eaf4cc5df91531cb180ce992852b10e1c075ba56e6c0472a0c1384839234"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.17.0/tkr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6dea76d008e3a92055f8e5ddb63a7bcf4aa6e0d35127b050eb512c30faa3cedb"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.17.0/tkr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "461dfcf1a7af2666648ebf0d27d50a469a24192e7b9e50e208df00de2ef0ea17"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
