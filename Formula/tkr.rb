class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.30.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.30.1/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "dcd89bc3ced1ce0a6cb9656791206667f70b0c2c3f1cc90d00595e16f8040f39"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.30.1/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "60fc12b34c985b1f4b52170df02304318fa493904cecfbbb574298e0192f1308"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.30.1/tkr-aarch64-unknown-linux-musl.tar.gz"
      sha256 "11b0e4eeb5de0a34115471a661160c235edc66a399e9eca926b37a29f8e6968f"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.30.1/tkr-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a8857c5c17538e6ebeb75b74d7e3ebfe17ca8ff9a2b39a9c5e02f8f87e40468b"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
