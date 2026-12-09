class Tymux < Formula
  desc "Terminal multiplexer daemon (tymuxd) and CLI (tymux)"
  homepage "https://github.com/tstapler/tymux"
  version "1.17.12"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tstapler/tymux/releases/download/v1.17.12/tymux-aarch64-apple-darwin.tar.gz"
      sha256 "2c3940009903768e3a5518b9c340968052c957065d36e5b0111051956911caa4"
    end
    on_intel do
      url "https://github.com/tstapler/tymux/releases/download/v1.17.12/tymux-x86_64-apple-darwin.tar.gz"
      sha256 "019f45b40380f4c59201a71841f9b65f97e79552ca3d0239c0db9798c563b92b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tstapler/tymux/releases/download/v1.17.12/tymux-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3e12e56ace83bf983124730c17d39fd1a8948669ff717efa3f7920122897f64c"
    end
    on_intel do
      url "https://github.com/tstapler/tymux/releases/download/v1.17.12/tymux-x86_64-unknown-linux-musl.tar.gz"
      sha256 "df048c347ffbe7371d3ff453426be6f071572fe8d30485f589d4f52c80819b6c"
    end
  end

  def install
    bin.install "tymuxd", "tymux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tymuxd --version")
  end
end
