class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "0.7.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v0.7.0/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "358e50006e779599f043cd05a1b63eb57e98af2d297ec3292ca1ac180d98e1c0"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v0.7.0/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "af8602258d9590958847f84b1ba3f1454158e73b91ba656e9eada3ef6af88c6c"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v0.7.0/tkr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "90aca044379c3142e537a506727cc5bfe6a47ee365cb5de23777c8affccc808e"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v0.7.0/tkr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8e1e12b4597dcc45b3d4ec4ff9abb651e8d8c5c33ab6e50897136d03189293cf"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
