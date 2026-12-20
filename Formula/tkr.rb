class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.1.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.1.1/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "c176c76db2fbae660af8d9a2c6da7fce0d54ff7232ce7db7f8bb4ab03d2ec446"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.1.1/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "11de151c4e482999fb37900810ca3ba26366c85c3e69383473369ff9ef7e5275"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.1.1/tkr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "45209c706b07693705efa33e7062a79818763c44183f7afbaa55122b728c9662"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.1.1/tkr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0e4402c8c00c5e9f4cec15501f8f474d2ae1e0efec2d275aa83117f7d8fc131f"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
