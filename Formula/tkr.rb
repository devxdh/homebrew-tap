class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.39.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.39.0/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "f889f961d5a58105563700e53ff6b2d5e274a82bed89f503e01ee1605c0a88ee"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.39.0/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "eafd07a3c1bb40c0cecf9ebfe4b370782a0ad05038d4c05b5fb09b284fb7f36c"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.39.0/tkr-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f7bb163a9300223ac856365b68da849efa9fc9606d095f9ae342d17bcd1e244f"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.39.0/tkr-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e32e974496ea1bce266fe1bf66f3fb507989c4c6f78784da1966f8d61bb55263"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
