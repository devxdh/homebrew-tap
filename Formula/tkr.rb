class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.37.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.37.0/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "60abfa8e2d9e943e6f2b03f7bf02c5786d847e25248cd733715a9c6ef621f852"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.37.0/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "cdc8c057a914047ee58870ac5715aed39985965a04a75d013d123a1cd79eb0c5"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.37.0/tkr-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c4a858bbff0816e969e6658d52845b1f724a35f67e37f55b51f0c3f922e134d3"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.37.0/tkr-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9e1fa2dd6b6fafc59e735650dbb5a6ebc073023a3abb04ec1c3c81bd03b9fe46"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
