class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.29.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.29.0/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "5462bf8079bd85c4f77df9429e430b1b00e626f1cfaa28e4b0b82f2faf5ed45e"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.29.0/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "f54de7b55c44286d200b6a4ddc1351de7cfd6e3bc230f56d304fc15141a19130"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.29.0/tkr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "01d3cf041d17098a79233af3ce7572687f6dc1e288f75712605f51cf85e86130"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.29.0/tkr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d9092e81ead1baa34184cb57c87dee18a77e4a2f5686f2735cf2107bf976d9a0"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
