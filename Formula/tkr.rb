class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.25.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.25.0/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "74f9cff443c44ab6bc7b49005e63acd74442a71f5ba61e37be7b6806facd16a5"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.25.0/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "af2b2c2b76d3316e4aefed737ffe05ca9df40a3cfb0f68b486ef297dab9cb6ce"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.25.0/tkr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6b27bf14e6de76ac33d9c202e7c8873120bb104d1d0cf5eab279eb494302aa94"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.25.0/tkr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bcd146a446d65a9fb0d5f4eef53667b91f536b544e2823073e69c6858354dd4d"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
