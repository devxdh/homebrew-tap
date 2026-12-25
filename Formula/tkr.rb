class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.27.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.27.1/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "0b9be4f78a3e700763a0d0f30345f935e2f0af467123767e92b5f176b9f9b373"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.27.1/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "47064eabe5ccbe42d94ea65ae7a54aedd1e39009210ec7462145b4bcc1d1c6b7"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.27.1/tkr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "78baad1f0b82e42635948c1eddf4d779333ff5f151e6d4b95cabbb103b651e1d"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.27.1/tkr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2bb7617360f6228c4b6a3588f6fed3849aaaf7ecf378d50da681f0c41c2803c2"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
