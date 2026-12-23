class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.16.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.16.1/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "740850a7157cfe0421adcdd40249bda6cb0bf5ad29a7a05bd79c3cc5831b6468"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.16.1/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "1add25d999fbaa651807867aa16b4bbe4eed0d3280bdb94004adc53dea6e5357"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.16.1/tkr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6decd4ac1788a2eaceb76730b78b39335625dc56526f48f53c4d3d35613e9656"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.16.1/tkr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4a32bb6f8548529332430f98c85e774001f6479b3895292bdb47a1c883f57216"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
