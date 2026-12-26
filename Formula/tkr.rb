class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.33.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.33.1/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "c8654d1bc01dc234f6b086c9f2048fe6bb4cb79fe25cc0b79a548da42b3498a6"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.33.1/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "edd4cc74cd6477f11dff86c9cd7d1aef849b6b80813aec663a0c5851c4aec8b0"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.33.1/tkr-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d30744939b559b95281251b3a8c8548cc56ac445537ca1873682745c530115e4"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.33.1/tkr-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ffc3bd44c6b10e4497de050e541ac481dae1d264201342699eb88c73b8c3fa73"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
