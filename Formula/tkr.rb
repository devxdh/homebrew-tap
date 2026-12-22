class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.13.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.13.0/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "44b01e70bd86506c33eb4240eb668197b600a3290fb8234acf1276ea59c9e5d1"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.13.0/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "f1b5ef720590150f43583bb976b230c26f47f1f238d4cf2a7173cba010948e29"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.13.0/tkr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "95968d506373ee10a7f633a15fdd8bb20aa53f25deb5c0f659f647d1440be3af"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.13.0/tkr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0a0b61462c40d20da6c45daf24287aa682d4b046ed4efa68f4a5a8028ec05959"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
