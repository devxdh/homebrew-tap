class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.23.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.23.0/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "e4bcddedb52013fd88a26d3b6c4fa572fb3adea3cd1416ddfe1185468707313a"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.23.0/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "09f6889a924ea7892d977637ca3a1470bb0d6e9acd6a60e734efb319840e138d"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.23.0/tkr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "56e71a81d18dde5c7fda9c1c9ee26eda2782c96fb8bcb6a1b74679867bfc6722"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.23.0/tkr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4a0720fc25a1ca41c57bc0a56123200d2ba723e67fb95428e377432bde5852f0"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
