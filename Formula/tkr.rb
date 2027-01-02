class Tkr < Formula
  desc "Local DevTools for AI coding: compact noisy CLI output, review diffs, hand off sessions, and pack code"
  homepage "https://github.com/devxdh/tokrim"
  version "1.41.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.41.1/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "13a96f5631d4082752a29eeaf1f0bbdee3a4051ff25736d7427556cee314a786"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.41.1/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "d67283b51d7e0844aeb7196a29568a85892e0a500689e9eb596bc122a478225d"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.41.1/tkr-aarch64-unknown-linux-musl.tar.gz"
      sha256 "32efdb24fd459f369dac2865eeb6b939871e47b77d6e2aad75821186ae0ec07a"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.41.1/tkr-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bf5ed6d4c8471f5e69721fd85ccb7a7ece0eb39875a0dc7bddfb4f7d66bd6944"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
