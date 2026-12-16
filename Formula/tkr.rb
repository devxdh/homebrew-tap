class Tkr < Formula
  desc "CLI proxy that cuts up to 92% of token waste from Git, web, and API tools"
  homepage "https://github.com/devxdh/tokrim"
  version "0.6.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v0.6.0/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "30d05223ce17d4bc688ffe23b327e80def40a3f77b4a1d9875a81716cb0ecbca"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v0.6.0/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "3213aac53d54904827c374d55a410ede2f69e44968a6c99d72d20f4718d54365"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v0.6.0/tkr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c9ff761ccc04efbb721dee11fb0f851dc37c7b8ad74cbaa6d6559101a8ffddcb"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v0.6.0/tkr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ee120b6fbb78e7e03768b5b55e1347b38d5c2c6b695314e71522684343d0ce7e"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
