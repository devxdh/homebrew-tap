class Mfl < Formula
  desc "Local HTTP proxy that caps coding-agent context growth without breaking prompt caching"
  homepage "https://github.com/devxdh/memflush"
  version "0.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/memflush/releases/download/v0.5.0/mfl-aarch64-apple-darwin.tar.gz"
      sha256 "ae22099da29bcb9496afe0cbf1bdf953d758852e849996826ba3f7e8772e181a"
    else
      url "https://github.com/devxdh/memflush/releases/download/v0.5.0/mfl-x86_64-apple-darwin.tar.gz"
      sha256 "01cc00eb9397dbe690c5ad6dce1d8926e567f81b9d05628078c123bfea8b0ee0"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/memflush/releases/download/v0.5.0/mfl-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a549d37abcae3bc3bc675de9880e8e51586e7b80da832e3b5a33014d09008eef"
    else
      url "https://github.com/devxdh/memflush/releases/download/v0.5.0/mfl-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4c6fd0a39460baa8388533872dc56b3ae68af5a6507385772f43ab16203f010c"
    end
  end

  def install
    bin.install "mfl"
  end

  test do
    assert_match "mfl #{version}", shell_output("#{bin}/mfl --version")
  end
end
