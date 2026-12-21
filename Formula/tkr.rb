class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.5.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.5.1/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "83f6d23bfd5da0651bce12e2748e87526c91bc6eda2f3b7d6986a8c0342f392b"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.5.1/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "ac2854b30b64483ab058f0a8c5c0688389b0e9ca17ee9e495996e8017b7f49b3"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.5.1/tkr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c6fe857f7bea9b676243949f132f4cc1f726d658deb61f55403c3e9e206b0316"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.5.1/tkr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2200793f0bfed20f3c9e57758239508deda3fc3c8dc505587bf300fe6dd19074"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
