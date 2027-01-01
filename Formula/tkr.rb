class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.36.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.36.0/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "c7fa6d3292357693b9600ece99e24ce441c5165dae7014317f8d4eb9de114cc3"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.36.0/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "18120dba0d2e2068057ee052042db35dd38bfb4aa20d29f80bd4c218ccb3cf8f"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.36.0/tkr-aarch64-unknown-linux-musl.tar.gz"
      sha256 "26d1db4249ea2034d11c15bb6b421812990a1c12a3743b9aeb749ea0e52f883a"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.36.0/tkr-x86_64-unknown-linux-musl.tar.gz"
      sha256 "79068f342e904860b19f64aaa9ee9555b2c4d367b67910df526fa04012deaa36"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
