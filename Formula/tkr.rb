class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.6.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.6.0/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "dd87349b4151f2d9cd0dd1f320ac14cf4af97331b39c7fd4114aa7723c8f30fe"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.6.0/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "d4a1db2c64ca3b15f187fc0cb39ff7b250daa1a4254609a3f43bda920766c72a"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.6.0/tkr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0c2ef7f42e1f092e7fea16bcbf2092ae5df29c9d5c67fd93c2a2287e6fed804b"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.6.0/tkr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0ee820277d2b112f467b285f8d9a11653d1d4c8a09d5e10c14cd1d4812ac7faf"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
