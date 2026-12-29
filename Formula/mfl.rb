class Mfl < Formula
  desc "Local HTTP proxy that caps coding-agent context growth without breaking prompt caching"
  homepage "https://github.com/devxdh/memflush"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/memflush/releases/download/v0.3.0/mfl-aarch64-apple-darwin.tar.gz"
      sha256 "854b5adef68f328ed8fbcf48a32f7da08efef8a4d8adba704ae46324ff0600e2"
    else
      url "https://github.com/devxdh/memflush/releases/download/v0.3.0/mfl-x86_64-apple-darwin.tar.gz"
      sha256 "f09a9fcbdd0faad16e3e14c1a97ee22d81f78502952a4f32561c53fe694e4f79"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/memflush/releases/download/v0.3.0/mfl-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5066eefb4d589f60df7df9795de0a160734baea3cfe93b6935cc176114ba1276"
    else
      url "https://github.com/devxdh/memflush/releases/download/v0.3.0/mfl-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2716971431b9aed07e4040e839e2e20a99ccc3f616cfac00750f9215de2b8819"
    end
  end

  def install
    bin.install "mfl"
  end

  test do
    assert_match "mfl #{version}", shell_output("#{bin}/mfl --version")
  end
end
