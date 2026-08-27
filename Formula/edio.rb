class Edio < Formula
  desc "Branchless shadow Git version control for AI coding agents"
  homepage "https://github.com/devxdh/edio"
  version "1.0.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devxdh/edio/releases/download/v1.0.0/edio-darwin-arm64.tar.gz"
      sha256 "f19b729a314b3f4a875e9ff18587a6a7859084fb3113caa7a06e88252d1a0993"

      def install
        bin.install "edio-darwin-arm64" => "edio"
      end
    else
      url "https://github.com/devxdh/edio/releases/download/v1.0.0/edio-darwin-amd64.tar.gz"
      sha256 "3c6e8d550a93621f1b1b30c20845d08377f865766ad29024b8ddc740bb603a39"

      def install
        bin.install "edio-darwin-amd64" => "edio"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/devxdh/edio/releases/download/v1.0.0/edio-linux-arm64.tar.gz"
      sha256 "39721863e427f5b400eebd122baa01d805c7a09906a68399132375347786a323"

      def install
        bin.install "edio-linux-arm64" => "edio"
      end
    else
      url "https://github.com/devxdh/edio/releases/download/v1.0.0/edio-linux-amd64.tar.gz"
      sha256 "f9a77b8690ff5056e6d8c420086e2bd7c6e8e573bc806fe3e04b6a5f027b3b75"

      def install
        bin.install "edio-linux-amd64" => "edio"
      end
    end
  end

  test do
    system "#{bin}/edio", "--help"
  end
end
