class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "0.7.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v0.7.1/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "c40160ec7c523125ca74e90865edb2ad4f52d4013f550ccd276e51022d8974db"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v0.7.1/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "cc87bbe59e685847d3d30510e47b0194ec1e6701469b28ed161613eb698f852f"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v0.7.1/tkr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7c02dfa61ff9d144dbb1ebcf668a62bf659cb138373fbfdaf49e5261294b4d07"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v0.7.1/tkr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "06f1e2b8768adf0fb52b837b9d9374c0b5e6502381af29b80ece2f83fcfc7606"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
