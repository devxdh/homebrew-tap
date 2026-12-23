class Tkr < Formula
  desc "Trim noisy gh CLI and curl/wget output for AI coding agents"
  homepage "https://github.com/devxdh/tokrim"
  version "1.18.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/tokrim/releases/download/v1.18.0/tkr-aarch64-apple-darwin.tar.gz"
      sha256 "d2aade7bba45cb545558653d5f86b77747cb17432d0fab791eefaf95f94863e7"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.18.0/tkr-x86_64-apple-darwin.tar.gz"
      sha256 "e0e73366330bbc131da35410e21499c22fda319d1be5b8a8010e87a96a7dee44"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/tokrim/releases/download/v1.18.0/tkr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "addf8da4636b104479ef399891fd56a7ff9dbca61f000fef01c6501be8b701c6"
    else
      url "https://github.com/devxdh/tokrim/releases/download/v1.18.0/tkr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c4a14a54aee6a96e1f897a258991f9fd77836ed99af68479b375c6b596dd9449"
    end
  end

  def install
    bin.install "tkr"
  end

  test do
    assert_match "tkr #{version}", shell_output("#{bin}/tkr --version")
  end
end
