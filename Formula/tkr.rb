class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.15.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.15.0/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "7e56be6dcec016b9663c4c2d89893dc89a78fcae15a7811f1989b330b452d61d"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.15.0/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "1a79f6a864138e5fd8f21d118260ee3070caee1de682dd12f9b4d8093cec5839"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.15.0/tkr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e882bbcd9e13da7f76ac5cbd5cc28fd8f450a283743a06b4a017844eb95a378a"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.15.0/tkr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2e3103fa24c6dd3ec4e690c027106089de1a66c8ad823656e56ed98079f58c83"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
