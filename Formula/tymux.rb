class Tymux < Formula
  desc "Terminal multiplexer daemon (tymuxd) and CLI (tymux)"
  homepage "https://github.com/tstapler/tymux"
  version "1.17.11"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tstapler/tymux/releases/download/v1.17.11/tymux-aarch64-apple-darwin.tar.gz"
      sha256 "6aae7db2d07dd829ee4e6fca83f2c1527ace329d5d1c64af546dcd9fbcd24f1f"
    end
    on_intel do
      url "https://github.com/tstapler/tymux/releases/download/v1.17.11/tymux-x86_64-apple-darwin.tar.gz"
      sha256 "ff9d83a331b66d491d138002e1e6e8bffd61cd73ae38bfc3640d8611f3def4f8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tstapler/tymux/releases/download/v1.17.11/tymux-aarch64-unknown-linux-musl.tar.gz"
      sha256 "341416fc12520c0fcfc4fd787db022804c9a0c0c48eb04a5fdf2514fe10c4d08"
    end
    on_intel do
      url "https://github.com/tstapler/tymux/releases/download/v1.17.11/tymux-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9e6711a4ad9836e505bf9d7f60a3ae8885c8b4ea0ce0d42cc373d8a48b8f3476"
    end
  end

  def install
    bin.install "tymuxd", "tymux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tymuxd --version")
  end
end
