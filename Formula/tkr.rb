class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.7.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.7.0/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "02131bf9d7bd28cc2589587b9ce0a8b4a8bf283f1d2c5ca3be9c66ae90ea7521"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.7.0/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "5f5e338c13f7575d661aa81cd340e1cdca9c8c6db6a91255642e6ef032a6eb92"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.7.0/tkr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e6e2d5a8eaec7c4a6c8b5c51165b3725971adfb950c97c570123a756e4e7db3e"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.7.0/tkr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1f358b4f10de5624362685b27f7a3aa7705deb6434fcbc9668f64e6fa44a0a2c"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
