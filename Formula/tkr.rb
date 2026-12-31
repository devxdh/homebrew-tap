class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.34.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.34.1/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "e58c6fac9cf7dbce189393518979d823b2bbabb99ff375d28c8eb0df5e76ed4d"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.34.1/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "2d195446eeb5b1374639876c267c9ec0ce5b196f827593595484c75c03a48a0d"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.34.1/tkr-aarch64-unknown-linux-musl.tar.gz"
      sha256 "84e758525b41354738069ef0175a4b75fa9933bc3dee158de467e85b826fd56b"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.34.1/tkr-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8daa520a4c5f17edee80b6c46c7529e5f0fa9f57c2df776a9b4befd39054cd83"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
