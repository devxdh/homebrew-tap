class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.21.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.21.0/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "e4c575983c43b0cbe05209a496d42605e6d350e3e88365dfa1d020b5d30b6c4d"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.21.0/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "3cea71d73ea8e5b7023f509cb4f4c3b30c1d4fce6698b2d91cea87664da76e47"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.21.0/tkr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c0cfa329331251dae6042c0f26c2c3ebf9fc67856571de8342ac653e0998ea7d"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.21.0/tkr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "52cda531d2fb392a2d8644ce1d694cdb6cc2572611000c5987ba15f2af842f35"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
