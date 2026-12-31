class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.33.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.33.5/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "f2c87acd1ecb152b2e005c1319075f733c1b10d373aaa01a638b6bd2047fdbf8"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.33.5/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "dd22c4972b395696de795fef7a908add20d3dd40a4886554b984f37084c8b9b9"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.33.5/tkr-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5851a8d56b8300bc9f32d51ed64e4ae0a65d572b518852b4ee72f87d1523ad79"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.33.5/tkr-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c945269775d35e88268d2d26e9903fbe02a22789d8771547da5dbfc37c975d48"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
