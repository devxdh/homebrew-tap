class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.31.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.31.1/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "a089a2062d849578afaef9673bae1caaa45822e171d81d618c3332fcbacc7e67"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.31.1/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "c5e83ac5306601e66e9def89ebaf5a0e39f29b7b010ccd0732110bc29bc32a71"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.31.1/tkr-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3030b4d9905c8d57db401a4918a608206de57565d10ac27ec04a932735176c21"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.31.1/tkr-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c9e0a5715ecca7a9e102f10d842fa0763993ebb739635a6dca14da6d337b8080"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
