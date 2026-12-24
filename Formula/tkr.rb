class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.27.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.27.0/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "737f4e8dfe2a18edf70b80b5a6b6a2b46879df58b236b9d6a7f30c1dcdff9653"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.27.0/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "4f78fb727481fdb2ffc3f72ec8f98a91b7b785f7c515944c3503a7d1da44110a"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.27.0/tkr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fd15bddeda979fb00aaaaf64381ccd7340e23c4954cf86dadcd307759493b609"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.27.0/tkr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d71e3d4bcc20f5e1f8930d7c43e0dc0e1c8219834c84cd6832a5b1d1b101518a"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
