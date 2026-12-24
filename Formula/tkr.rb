class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.26.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.26.0/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "e3cdc0254152ad162ffdb8a307cfc7607ddf28ab744d9c58004a6843feed8924"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.26.0/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "8ac948df71bc8eb5844528fcab9aad04f54fa39d1968c55a56bd58065109da9f"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.26.0/tkr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "93e7c901301235db33bbad46be42a3b70e2d88bba8b57f2e1b6dcfbdb76447f2"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.26.0/tkr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "769842f40a50420c8a4702558fc7941469999f86f9e9a445aa4dd781fec4c251"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
