class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.5.0/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "b51ab069571c725298af8c1e9f2d8e45f52beb951d90db81073fdf59a549877e"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.5.0/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "2095cab08b849005b24fef77f6c9d926fa8daa7d978a7c45aee383da004a7df6"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.5.0/tkr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a258cc9369085aced5c1ea84dfb4c3b2dc1af7017cd71417018062f4d6a111ee"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.5.0/tkr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d99ef87edfcba8268b4c90540620c17a58123cc0530f5f7ac3623db19a78c1d6"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
