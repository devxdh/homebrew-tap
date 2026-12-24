class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.22.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.22.1/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "5bb07a08019f1482606ec51fdee632c1913284e9c43182fb9ade8fe2517eecc2"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.22.1/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "68067675d2a7f31774eeaee5db73dba6ffb84414cf01f93af596fc0a6d6f149b"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.22.1/tkr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ab338a32e2be18e4668b14a8def4246f6f96e87ff114bdd025f97d88fc643b56"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.22.1/tkr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7c9d516f9011e51673ddef02b8f91b39092fca2c97b341b2c005e1dbf1397ae0"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
