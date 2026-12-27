class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.33.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.33.3/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "ef0b6ad55e945e062414aca568fef9698fe02035b454a9850f340ca7c2212899"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.33.3/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "384e90707b971884ba7d548539167e1d413322492faeebbfc088befb08496078"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.33.3/tkr-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c5d3392f8fe796efbb061486e5c6dd2967de57013d1bbd5aebdd9c424312a789"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.33.3/tkr-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c938a827af8eecb74bcde12657c42c0a41e40e1b781c3097dfe644e28e45d4ab"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
