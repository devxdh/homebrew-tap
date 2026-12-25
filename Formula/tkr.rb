class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.30.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.30.0/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "373aae52f1f1c756e363245f4a7bedfa5ceb7736c92f0e0b02b61fe0a3a79094"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.30.0/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "194936412cbd5853106985c0b4f7fe11886ff7ccbba999543785e5d18a1350a9"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.30.0/tkr-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f2f12b0261d72959ee2fbf369519db884901e5668cabca8c74a224bd6453ae2c"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.30.0/tkr-x86_64-unknown-linux-musl.tar.gz"
      sha256 "679159ad1a9083c8ea2609d212b008bfb182f1528159439ac8e0f2035af36c34"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
