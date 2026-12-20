class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.2.0/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "e48fa433fc83b0f88b6d3c78e39a6b2e526bec7cc83bc06c08e3497d894c942a"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.2.0/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "f35e37a6d4c8a891455c7ff91f2b6bcf9a4dcb8308f1dc27a0a2b77792ea0871"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.2.0/tkr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a84aa5f3482b0abce5b1c4a7389367693c50768ae89e8a8dac8f9f0a82f0c4cf"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.2.0/tkr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f3ba5399541ef852c064beb1cab3759a421b4042c38266fb1340225fd77780e1"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
