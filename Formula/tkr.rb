class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.11.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.11.0/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "e4bf95ead58e8fe6d03ff878795266cd725b99cc1cbd2aa1c6e278cd5f5622e2"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.11.0/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "94910c6ef5fdb652326d493cc3015d8f4f3f3ce9184ee20d804f17b4c4de389a"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.11.0/tkr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "909c6677dfbb9c63b436b74798493f28d18d58d649397fab3f41b31fe153c5d6"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.11.0/tkr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f28b53c63c7f9e4e7b2c73b22241b74731731e48c747e5cec902283bc7954fdf"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
