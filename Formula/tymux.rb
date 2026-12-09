class Tymux < Formula
  desc "Terminal multiplexer daemon (tymuxd) and CLI (tymux)"
  homepage "https://github.com/tstapler/tymux"
  version "1.17.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tstapler/tymux/releases/download/v1.17.9/tymux-aarch64-apple-darwin.tar.gz"
      sha256 "810579a3bda85c7779f6af65df5e946959918757c13885cd0f0175e4dddf7869"
    end
    on_intel do
      url "https://github.com/tstapler/tymux/releases/download/v1.17.9/tymux-x86_64-apple-darwin.tar.gz"
      sha256 "82d278a75b16f36d73bc8238f53e892877a657f5c947eaea055dd2871ed329ac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tstapler/tymux/releases/download/v1.17.9/tymux-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1aa75c1747a43f7ffd8f5dfee7511c14db6e89bc60a826d164a364d50be8e22b"
    end
    on_intel do
      url "https://github.com/tstapler/tymux/releases/download/v1.17.9/tymux-x86_64-unknown-linux-musl.tar.gz"
      sha256 "18548dadcbbd16b1bbc8c4665ba3ecf94fa03304080d472b08f655482fbb42c1"
    end
  end

  def install
    bin.install "tymuxd", "tymux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tymuxd --version")
  end
end
