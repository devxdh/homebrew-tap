class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.1.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.1.4/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "c1c8f371d7205ee53d2212aa3f6cd6049de80794f641d8fd8538ee6d60e0cf39"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.1.4/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "d1e44bf70e9c4f0da165d7014f0663d8c61184f3f214fe4d345cbbbf42f23160"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.1.4/tkr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6e1090342270d4acdbf503bcfcbb8c679945a91fb7f98742ac823be278ba8a63"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.1.4/tkr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e24d8b7d744d27e6bcb7bed6c9ed44b55f7437814eb7896a3ff3555d523b5ed5"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
