class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.14.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.14.3/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "b2ebe344b389dad5c05f173a969329d8fa23ea0d99d51cb67282f7b090b667e9"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.14.3/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "cbfc33db738897c1ceffdf3586bdd171d5d9ec0ce2adc2589eb99961c3f986f6"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.14.3/tkr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "05fbeb3dae23542d2e2aa5f5c9dbc8e233ae8fbc2959ac89180c04a178642b9f"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.14.3/tkr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e1fc3d8c03f1054f59824ad55fa18ca588e19adbed56c04e1b514bd8c5ad7378"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
