class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.1.0/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "7f5ba71b1ec6c50200c25e7099e692b13802663d9b52b4d298c036d5656b936e"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.1.0/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "c5c4ed3ab99a3d88eb16a4a84a015924248a105a3a8af520565efc89b19e98e8"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.1.0/tkr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3b10d33980b6d007f98ff18dac3097e2139970dcdea76847855e965ed5813a58"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.1.0/tkr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2050f95702f5e2d3fecfa37d4466953dee59fb35389ad191151df9ee58e6b7f5"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
