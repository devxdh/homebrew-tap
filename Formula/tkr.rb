class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.16.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.16.0/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "2b5c4982a17b0e0f358f3767de80b3021086e4b1fa452012406b183cd550ad6e"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.16.0/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "b75a95e3566f16893942c1fe601ebcb81a863fb8c88c7046df472036c23081fb"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.16.0/tkr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a1126d53dcebe6d2ebce3d519eb2f6403080699869a05b957ffc70439cb3189a"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.16.0/tkr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "62200e2f65cfc44862e65ba08cbe3c394cbce2cb833ad8d97ee6355a958834d0"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
