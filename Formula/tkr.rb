class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.28.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.28.0/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "a3c5d35026e4778205be1d676edfb4891d2c3a1a4db686e65ccda07623ab22ff"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.28.0/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "dd26ad2840d3dcb5566d77274023d2f9ecb8dddc119536163cf7b4d7d34c1dbb"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.28.0/tkr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6648cc89c6a6544e5eef2000b67860f663a05227c93044ee7adaea7b0f3e4012"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.28.0/tkr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f1e93fba690383e98e0b5921e525f5606d45ee690cd745642eeee00e7ebbd8f9"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
