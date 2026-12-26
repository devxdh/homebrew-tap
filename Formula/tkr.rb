class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.31.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.31.2/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "74ab6f1b271a392ed3cf4c9bcc305578fb3a7b1e3d6325bb8ccc09670d9c8cb1"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.31.2/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "b30a6508e1751db4c3dac27e6ff8e1e3c718d772345af3cb4c9c7ae36539508d"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.31.2/tkr-aarch64-unknown-linux-musl.tar.gz"
      sha256 "902da9a57227573b0123d4dc277fd5cb0c8c593980232ef6bc31b6a26807c1fc"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.31.2/tkr-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b034daa377125f343deaa92be44fa477de5914be003ea1aa07e443216f222fb0"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
