class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.30.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.30.2/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "109e839996107484889f554644c11a9741054ff78e11b72a1a6d8cfd132ad42b"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.30.2/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "80237fc6ed92451606b161ac95d33a430549790fc13b02463c45b100dcd3b495"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.30.2/tkr-aarch64-unknown-linux-musl.tar.gz"
      sha256 "896bea786a2495c3c5dd9acf03e635f11fba8964ab0c5051e5fd488b1d10c067"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.30.2/tkr-x86_64-unknown-linux-musl.tar.gz"
      sha256 "376b9d33de4eee0943bd574cfa1b14ebe10c224f7e2c4c50f1cd68077210484b"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
