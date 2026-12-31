class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.34.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.34.0/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "98cbce813ce22fca81123ae86625544dcecb8f54ff01bc0a76cbdf8bdaa1b125"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.34.0/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "13383af0acde8042d88c09300e1d599a44bc8bfafc7a7ec39936372319bb3100"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.34.0/tkr-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bffac847c7535ba83414ffac03e3abe6f2c65251507191a4cfd63575d60094b0"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.34.0/tkr-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cfce4d01b780e541e7a7ed71c661a3a6d051d526bcec1e09c941fcce205f06eb"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
