class Tkr < Formula
  desc "Local DevTools for AI coding: compact noisy CLI output, review diffs, hand off sessions, and pack code"
  homepage "https://github.com/devxdh/tokrim"
  version "1.39.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.39.2/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "2562171b276fe2656cebba2ba792ae8e6960b605ff0430d2639ef2f12f9aeae9"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.39.2/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "66a0de5eb59b19e9a5c99f4f4751c8cc958b4eedb9d3b6c9d3d7fcec6084d872"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.39.2/tkr-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5e33cba81ef5f56526a6d453c76be6f1a3ae38d662b951f188a3986519d5d444"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.39.2/tkr-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4f282e3564066db4838c78bab88676f4b96e7e83a1e193f06cd77fb8cbac980c"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
