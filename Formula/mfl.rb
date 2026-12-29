class Mfl < Formula
  desc "Local HTTP proxy that caps coding-agent context growth without breaking prompt caching"
  homepage "https://github.com/devxdh/memflush"
  version "0.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/memflush/releases/download/v0.4.0/mfl-aarch64-apple-darwin.tar.gz"
      sha256 "628424dd0a4be98e9d3433108a5c1f44a7bc0b2e916fecaf981e709996fdf93a"
    else
      url "https://github.com/devxdh/memflush/releases/download/v0.4.0/mfl-x86_64-apple-darwin.tar.gz"
      sha256 "b6cbd78f37165458b3778d9b84018b5003bb5fc9099d13b4e79b8a1e37f7f37c"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/memflush/releases/download/v0.4.0/mfl-aarch64-unknown-linux-musl.tar.gz"
      sha256 "56398834e9f786ef3e0305ace7d3b4a075d17241131fadf7a6ce71b40f69040d"
    else
      url "https://github.com/devxdh/memflush/releases/download/v0.4.0/mfl-x86_64-unknown-linux-musl.tar.gz"
      sha256 "eff7dc1890a833179a6df6289a43b7f3ba3d4d300977d5124d934c071fdc6dce"
    end
  end

  def install
    bin.install "mfl"
  end

  test do
    assert_match "mfl #{version}", shell_output("#{bin}/mfl --version")
  end
end
