class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.32.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.32.1/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "9abab9e6ca499afe3313d82c7293f2f2c6935db802ebced59b3a3737a7cb9f59"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.32.1/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "07fff7b4b29257e0d418f538902bf8327b58c1a58b94cb23ee4d69dd4c9e8822"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.32.1/tkr-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0eca5ef6d097bde2fe7699240ffbc728e3c93b9ac05f9dc57c0d26f1a28564a0"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.32.1/tkr-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bf570686051fa5201cc940f56fae1ce785c9e0cf06009b883db2d764217b3227"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
