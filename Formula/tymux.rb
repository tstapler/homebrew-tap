class Tymux < Formula
  desc "Terminal multiplexer daemon (tymuxd) and CLI (tymux)"
  homepage "https://github.com/tstapler/tymux"
  version "1.17.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tstapler/tymux/releases/download/v1.17.10/tymux-aarch64-apple-darwin.tar.gz"
      sha256 "e0a512c1903195b28e2bccb2899d77b51df25db254fce3668e4ada2b51380c22"
    end
    on_intel do
      url "https://github.com/tstapler/tymux/releases/download/v1.17.10/tymux-x86_64-apple-darwin.tar.gz"
      sha256 "9c077d24537e9a02ca277e41ec363e501e07e0ba49cfd85f8bd686d07cc105d4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tstapler/tymux/releases/download/v1.17.10/tymux-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6c2c9bc4188a7d960748d7cfb4df325bdded26f11a6d77818782e3328ba574ca"
    end
    on_intel do
      url "https://github.com/tstapler/tymux/releases/download/v1.17.10/tymux-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c5405bacfbc4aa47ed73d0357005db430810e90b7d6c0d0fe83740a35863919f"
    end
  end

  def install
    bin.install "tymuxd", "tymux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tymuxd --version")
  end
end
