class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.33.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.33.2/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "6afad996e550deb274f6ac0a1dd22301ece82f399a46507168b411f38ebfa776"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.33.2/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "ccb6f1e893c56ed71e0ff21e2cc99a528a06a329159c2f4aebccee3f36e04437"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.33.2/tkr-aarch64-unknown-linux-musl.tar.gz"
      sha256 "da6ad303464b753412d32e9e8f917558d722bf519b1b49588cf761e5bf7d64ad"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.33.2/tkr-x86_64-unknown-linux-musl.tar.gz"
      sha256 "36ceb787f29ecf24b70051f2b2664ce5ccf02dbde9a4f05f253b1b35f2fdf565"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
