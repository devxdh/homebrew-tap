class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.12.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.12.0/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "b64860c76adbbb7e7f578bd638da7e779ce044e805bb75c63fb0d067211b514e"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.12.0/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "0003bccac015200fc21a9e24355dc7f6e1391da865be7aad97fc2235071ce2bb"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.12.0/tkr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "34ffaa45b2f13b1711bd71dfa2f7b582ac9d1b44b88963347a5bfee3ca7da179"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.12.0/tkr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "387d02898b4f9f88c18985e57f4208e496224c0e319283ddc9f14bea357c7428"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
