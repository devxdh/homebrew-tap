class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.33.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.33.0/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "bfe8c92e142313093be7e4bbac5753efe0b4b70226fa83c9cfa65b55c5052520"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.33.0/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "5750b9bb8a30e802c80b0c20c6f9b8f4dc15abb54ad44881090086a77eb892c1"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.33.0/tkr-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d8c7c3e6fb2ec56091c032042baacbe3b8745810cad50c4940be4648e77c06cb"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.33.0/tkr-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6a68e34c225421dc30a1b4a74a0a69cc0ccbe10722abec4da0de66a4abbf0b43"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
