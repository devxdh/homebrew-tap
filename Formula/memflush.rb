class Memflush < Formula
  desc "Local HTTP proxy that caps coding-agent context growth without breaking prompt caching"
  homepage "https://github.com/devxdh/memflush"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/memflush/releases/download/v0.2.0/memflush-aarch64-apple-darwin.tar.gz"
      sha256 "7d07c168ca7097359279c9889d43db307e0db8dd5c9107822d0331b6885f03e0"
    else
      url "https://github.com/devxdh/memflush/releases/download/v0.2.0/memflush-x86_64-apple-darwin.tar.gz"
      sha256 "cce8081077d777905c81dbd8e6785ac44c98cd1f074eca33f6a16083712f3d4a"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/memflush/releases/download/v0.2.0/memflush-aarch64-unknown-linux-musl.tar.gz"
      sha256 "316cc22e20e388044165e280a544386abacf588c0c08eca232b70037916bc7fc"
    else
      url "https://github.com/devxdh/memflush/releases/download/v0.2.0/memflush-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ed3dd4ee7d2a43891bf88d2cb4143af7000174525530de17c74a66c3ee474bff"
    end
  end

  def install
    bin.install "memflush"
  end

  test do
    assert_match "memflush #{version}", shell_output("#{bin}/memflush --version")
  end
end
