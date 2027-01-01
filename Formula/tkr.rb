class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.36.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.36.1/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "ea72a65cf3b9bef7f1ab1a652c1912eefd22a06012da85933fb9deb713263d6f"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.36.1/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "9542b4a6164afcf8d3385a1c9a9097b1300e7d8e33589eec932ddc5a006bf19b"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.36.1/tkr-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8795b9581a28d9aa57e75c1c29487f93ef565393c42687b44fb0ce43e534ed10"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.36.1/tkr-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7af0af101f4121778e1ca10f57b760201c84ed8104b4b34cc0e3f1dbc47211fc"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
