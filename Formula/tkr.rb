class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "0.9.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v0.9.1/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "8259dbe9ce93ca2d72ba552c7661a0e6510a2fbf20c885168a3f1997caf2c06e"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v0.9.1/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "e475e91d13e25b0e84734487096786fa8ceb9dbbef92dd9e673dea6f0530adc2"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v0.9.1/tkr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "00c79054813fe457115ef5d986602af97cf4b94fbf7b7595069d90343bec1db4"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v0.9.1/tkr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9b7a150abb9895c856c1781b7813e0a083e6cb6dd42f8fe5d904b4fe3171549a"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
