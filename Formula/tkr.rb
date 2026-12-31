class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.35.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.35.0/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "2ccb0c3c30c82f8ff2552a485436c4b3c384e9262484a129d410ccb8e292a29b"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.35.0/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "2e6cef6e323fba6aa5ed0098a8fc0c31601aafbe3c9d42cabc3a548b5c831421"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.35.0/tkr-aarch64-unknown-linux-musl.tar.gz"
      sha256 "593020842e740a52c6f510dd5aa7a980927d17c4842815921e810826b3ccf302"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.35.0/tkr-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a262366a315fd666aa8653ee49e743572638db2fbb6907560d79e9e01e5ec49b"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
