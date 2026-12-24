class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.20.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.20.0/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "6814b9140d88ce78a306f6f06f4f16626a38fe7f3bb774cb553cb32b85cf6502"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.20.0/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "0deb7f4b92a44220b6ffd445a7f51577fbca741ea0605afe4c451a2b34744d60"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.20.0/tkr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ed2e2a589380ce742d4c83a99d4012b5742f993571feaf218cf9569232e84b1b"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.20.0/tkr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0b0351e170593c1e0fde026bbba7a1a67d06331f2def48d66f48cd91436c2ecf"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
