class Tkr < Formula
  desc "Local DevTools for AI coding: compact noisy CLI output, review diffs, hand off sessions, and pack code"
  homepage "https://github.com/devxdh/tokrim"
  version "1.41.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.41.0/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "f8fa11351c6fba16310bef8f508f5626a91c266e24e944caf35e3b75518a6322"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.41.0/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "4b1560dbf0d3fcf5127120657828d3316353b1151e69c089035f55b1d196365b"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.41.0/tkr-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a3551bc374aa488240e00039d58228e2db41662a63f0020c510d72f03eaa7a8b"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.41.0/tkr-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c675d7d711384377aa25bc849ce0fad9aef9228b314129714d376489e99645b6"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
