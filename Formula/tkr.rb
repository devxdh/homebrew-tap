class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.14.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.14.1/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "2fff4e9315275e3d56a7be557ad560605d3fb0411bc5b1ff0a99c9c9fc9d6ff4"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.14.1/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "42b3e1e5ea50dd45366a0a9853063794961ce06844235e1a6144fa355a340adc"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.14.1/tkr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "28888efc0ab1dbfa3438fcdb6ac0067d3d3e19925d87dca30295f918f59abdcf"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.14.1/tkr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0296ac6ac783b4ed4b916f7d37376f7e47d8736c5455bcf71c01c5d0a7812956"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
