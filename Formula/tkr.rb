class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.33.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.33.4/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "e92af15fdcd08587f93cd41e02119f11cdd7b044999f13b4ad06dbd6ec6ac81f"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.33.4/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "877ca31d841198e0fc67a729b4b5fb5f719dd537748f72e817d9783e7007d90d"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.33.4/tkr-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b03db5780d45a0ab7c9c35164bb18271778af0d2f8b034f97952ba65216ce9e1"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.33.4/tkr-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e4ea663ad49595a12b566d7ce97ff8963551473b13c1ab97259136da0fcb49b3"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
