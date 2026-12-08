class Tymux < Formula
  desc "Terminal multiplexer daemon (tymuxd) and CLI (tymux)"
  homepage "https://github.com/tstapler/tymux"
  version "1.17.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tstapler/tymux/releases/download/v1.17.8/tymux-aarch64-apple-darwin.tar.gz"
      sha256 "e8e3d73ffde7e9a02ab59a7f3fe315599c05deb93c62057dd77099d6237b9e80"
    end
    on_intel do
      url "https://github.com/tstapler/tymux/releases/download/v1.17.8/tymux-x86_64-apple-darwin.tar.gz"
      sha256 "f65b0386dc355ccdcfc35b6738c3fd6c05d1e0cbe0145a29903c185df4fd70bb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tstapler/tymux/releases/download/v1.17.8/tymux-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a3398a25fb36da12d1511e4eee16c63502621469e5ad5ec8d8df57065b265366"
    end
    on_intel do
      url "https://github.com/tstapler/tymux/releases/download/v1.17.8/tymux-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0bcb5e7b44b3f3d32a519677c557606725267c1dfe79e75a813514438fff8129"
    end
  end

  def install
    bin.install "tymuxd", "tymux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tymuxd --version")
  end
end
