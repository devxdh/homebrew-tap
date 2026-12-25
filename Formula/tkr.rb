class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.31.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.31.0/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "b578333bee82db70cf04dadbcb941c386176ba95bbbaf6df40b20e798f00df74"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.31.0/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "c50294da558a03b9c46be58b86ac5e3e775e2130dc2a19fcb8b6f7a8a060ae67"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.31.0/tkr-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f6a4dcafd68549085cd8b98a09800f4e20205a421cb6e6024aca6e7bd31763f9"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.31.0/tkr-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d3d5081ab12e46e8211c73f4403ae1aeb1dff2a9947fc34e258e82c19a132ad7"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
