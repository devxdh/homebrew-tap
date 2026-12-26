class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.32.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.32.0/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "8cfcef14aa7c664f428848a101d5ea1b82430807ed89f9f103cfead339ec7c15"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.32.0/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "c8103ddccd1421ce1944feffbe3aed473e0bcaab9688745daa7a0a5dd5290010"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.32.0/tkr-aarch64-unknown-linux-musl.tar.gz"
      sha256 "79d58b26bfb9979a0319ee7204d17f6b69040985eb75c64e2f92ae8b5fdb336d"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.32.0/tkr-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c5f77a98cd54101087348f2a534249ef38084656647b17cece2be2d8a7591569"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
