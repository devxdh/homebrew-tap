class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.22.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.22.0/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "875e22a877627eac9ff45f02c47ac0fc8577cb8809637d5cb6851b4d3c44334b"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.22.0/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "b7040d0e9de62fd1fbc4fd94b9866f52fab45520da50bbc029fbde7a63b6b353"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.22.0/tkr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "957174982838f55d9337ba5489af0543038ba5bcb5557ceba15492cd92451e63"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.22.0/tkr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3e9f50706e8cdd238af45401df66ccf69eded44d25f02e3b52f025bc62617509"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
