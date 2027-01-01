class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.38.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.38.0/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "6acef7b8df26b8b030cfb2efda617b6bf54e94ccd430cd1d08389eb378300cba"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.38.0/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "7834597224a1bf242ff5fd526d42aa52e381829898394304c7605b99a36c5ac6"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.38.0/tkr-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b7232aa61936fb16604a37dc4ecd533113f432f589bb595d4447350804e69a62"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.38.0/tkr-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fc2bb278f625aaac71658b9a5c5653fd9ec925a275209b2c75948252e0e50b29"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
