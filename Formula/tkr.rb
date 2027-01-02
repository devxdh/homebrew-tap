class Tkr < Formula
  desc "Local DevTools for AI coding: compact noisy CLI output, review diffs, hand off sessions, and pack code"
  homepage "https://github.com/devxdh/tokrim"
  version "1.40.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.40.0/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "a8f68c01ee4c81f1c6c11f7fec5886a4e49def5957b0dab334fffd83a138ce44"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.40.0/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "8989ce36ddc96a1bda368deda2b5da87baf5fe290cba054df0005cf774d495bf"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.40.0/tkr-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5b37ac327616436b21250b4b1134856e3831742fbbdf73b23e5ab37d7128ec02"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.40.0/tkr-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6048353f2385224adaf4e4ad0884f45db4911cf8749aa649e87aabb4c0542716"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
