class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.19.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.19.0/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "ab3888bb00728a286acbdd1f0f5cacfe3e0d37f5ea11c40cb6b80dd5e53e346d"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.19.0/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "05a14eb92107924e553a9adfd0cabcad18d1cadc22e6891d5aec9de12e2764b7"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.19.0/tkr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3a8b65d6b8ff625de5a8a64c563f5958f7d3fbda9ba316e36597687346b93548"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.19.0/tkr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "de5f7f5baaf0a5c84e1f2e55ccde0fff0807acf6ca06eb2efeca4b267996c0bc"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
