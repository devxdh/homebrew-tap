class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "0.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v0.5.0/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "8eeed36a4f6d1bd12b443fe1e115b4bd72808e87f0323b7157f41b49ee57fb0e"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v0.5.0/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "842d26d976b7aecc8502e179f26b484370466566ad35ac63b6758100394cf88f"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v0.5.0/tkr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4f9270faa7dcc5375e3eb6b04ca7afa0eb477473579ca04fa2a22a45244ff882"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v0.5.0/tkr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ac59c9e7ba93beb05fe69860f3ddc214c63474e0d18ecb3a83bf6fc631e5f9b1"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
