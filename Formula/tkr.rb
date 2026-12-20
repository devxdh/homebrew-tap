class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.1.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.1.3/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "8b0671503c0db0659d8f4694a5d8d6099b9bdfed1e24698d4685cc57adcfe1e1"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.1.3/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "d59ce9275dc9e0e5c29595b8338ba1b68ae658288653ce0f936fda46fd4ee71f"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.1.3/tkr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3bcffc85358ac76a62c6f2e5f7eeb354fca2574e832a68f47057e420619d9fc8"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.1.3/tkr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "24bc60dc0caddb4cd0162b1e6d5529d8aeac05bb6b48eaa9406e240912c8e6b1"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
