class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.27.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.27.2/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "c25bee772195691c9682b6629f8f98d1abacc991d6db059111d9a53b4ed22490"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.27.2/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "decc7e3bb36f1b2a86ef2e2f1a677e51d0ef9386e01dc42f2f2f1afb75e1328b"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.27.2/tkr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "00586cd62b4c844b3daf44544dba4b2c34bbbf345aa5c33c16572181b3173026"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.27.2/tkr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "14769cb6d22eccb644d225ed5f169c03ea010f3e1ec8a8f9a9a7e570830bf122"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
