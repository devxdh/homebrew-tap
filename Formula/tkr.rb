class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.8.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.8.0/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "416069f1e524848bab6db77f39f67e9edcac2dd42dd20765d0e34b416b9a4452"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.8.0/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "9ecd51b62ca4ee15b38955b8860b95f14f5786b1a2d54f356a8ffaeab72bd85e"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.8.0/tkr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2ba952819d091e43b0dfd2d48492b82ce8e082d166a44142ed567f719dd5c99e"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.8.0/tkr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d5b4843b5aef436da416e33080e6828015f96dd968ee1667e820187fb43f04bf"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
