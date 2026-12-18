class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "0.9.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v0.9.0/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "2b1122c6b216a2ce516ff0263265b4ed0d25d1029402e59089a5363ade5a49af"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v0.9.0/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "8bf62fe7c3ffddb19a465529507cbf68eee2d99f561c9c8e1b390d7f9a8e7ab9"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v0.9.0/tkr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "866f2e9f3a72761e081e58d8d38c1427eab1ea50e60ede2c6a2d20dabe61965a"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v0.9.0/tkr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "711e1e20faef174c1cb09d5723a0d0d665ecdfd11efee3b0e4594fb0444d739a"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
