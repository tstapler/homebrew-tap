class Tymux < Formula
  desc "Terminal multiplexer daemon (tymuxd) and CLI (tymux)"
  homepage "https://github.com/tstapler/tymux"
  version "1.17.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tstapler/tymux/releases/download/v1.17.7/tymux-aarch64-apple-darwin.tar.gz"
      sha256 "d916037489eb22e036af7d4fcf538ed9a464e6365cbe0088806d1a8ae2042fb5"
    end
    on_intel do
      url "https://github.com/tstapler/tymux/releases/download/v1.17.7/tymux-x86_64-apple-darwin.tar.gz"
      sha256 "8ee3c879fa3a2adb6d4e87ff7755bfbd2817787963069f77ea0eac4bc1bd7597"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tstapler/tymux/releases/download/v1.17.7/tymux-aarch64-unknown-linux-musl.tar.gz"
      sha256 "278e612114c5d1a7465bfd529076acc04dadb5a4e4cb31ca180b6869a307fb42"
    end
    on_intel do
      url "https://github.com/tstapler/tymux/releases/download/v1.17.7/tymux-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9b5884b1577b37588919fe12f3eb5012dd8d869ec7b954e559db688576dc269f"
    end
  end

  def install
    bin.install "tymuxd", "tymux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tymuxd --version")
  end
end
