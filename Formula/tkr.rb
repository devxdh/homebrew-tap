class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.0.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.0.1/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "60c0c074181d2279bd53aed2af3b0b15d9ce98e662e178395102067a8277580b"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.0.1/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "bd9750a5421694c975cb6d1f0075aeb5214a43a79b8b2701d90b82660f35f86e"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.0.1/tkr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "07ab40bda5e4c54f15807f5b91b887d808b29c8925ba7eb52c33d1f3e3f4a907"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.0.1/tkr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "446cf40a7ba0e2d251568d9ce24d2050c98fb72cf074e7b038c3c58bb456a369"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
