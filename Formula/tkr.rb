class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.9.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.9.0/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "f8f6fa5d73de2306450fa811d2a1e1a65b40e30fdebda45045e2a174dbb9b1e1"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.9.0/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "cea835e190cea9ebd2d8ceb6ef26c3021cf991765750df23b24853090dda705e"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.9.0/tkr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "180016a1881234286bc737eebe1c96ea6010e52b745773e58d9640c49049c4ab"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.9.0/tkr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1c9735a242a5e6a1c51da052dab7257efab760f3cc10e506d1cc15d2a34e1050"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
