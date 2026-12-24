class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.24.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.24.0/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "f0a879a7b203d8cc98b9c555322ff86955735d32c4f1310dc726021a6b70ac66"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.24.0/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "15bee96f2e74f196a6ccd39971a1dc62a3893115b6651b27631f7354ff6e53c8"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.24.0/tkr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "49b87c167417cc455a09027ba7ac17658bfb4f5eb3776765eb8c4b8a931c7781"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.24.0/tkr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fa8384e6eb28e61e8a09e3577695b9992caff4ed13f5a3806f5e8ba597003c38"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
