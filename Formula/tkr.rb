class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.1.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.1.2/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "0cd141b129fe6f588b354f35a9949f81e77a8f3087ce1d9b2a7ddad5dee847f4"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.1.2/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "41dc61329768dbe1a2eef0a3f85354d2c4a91d6aea8962bb34616c36c75a7fb9"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.1.2/tkr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "87bbf7a3790208b8c04254869cbdac02186efe27dc568696e2b39adce123cd48"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.1.2/tkr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "98f07297044ee2aeb2c2ea42783e83a0441e5e074d0fce8a92f3f37f13431037"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
