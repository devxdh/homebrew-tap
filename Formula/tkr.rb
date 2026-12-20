class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.3.0/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "daf33d01ace99f85107efa9817dd3803915dc2ce16f2741921177cd1df9b2d48"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.3.0/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "b264a40309b1f524c803c7f08cc27a8e09bc2f9cf65e2bebe48e1d18f08b88e0"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.3.0/tkr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e6495184dbd8870a3556f2ab14c5f257e0df30d785c432d67daf3886551e717d"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.3.0/tkr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f91e8f1790f44fb1ae7de22a952675f382f0fef711ce3596c7d77ecbeb2baa71"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
