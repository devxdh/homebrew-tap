class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.4.0/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "b9a26588fe92b0237649dda91e790cfb6cde7d19216d5ec4edb29d4584c30628"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.4.0/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "fe4f71f742110302739b9fa2698c949e629cae5d775c579d3b6536d221da5a4b"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.4.0/tkr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ddabdafdad856fec550b5589338476262d6eee28290b44d7dd56389ed506da7b"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.4.0/tkr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "13fd5114b95118e39f8bea5fb14823fcbb9baf60fce48fac3d65ddadc73a70a8"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
