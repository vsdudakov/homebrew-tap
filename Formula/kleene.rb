# Written by kleene's release workflow for v1.0.40: do not edit by hand.
class Kleene < Formula
  desc "Coding agent in your terminal that also uses your browser"
  homepage "https://vsdudakov.github.io/kleene/"
  version "1.0.40"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/vsdudakov/kleene/releases/download/v1.0.40/kleene-v1.0.40-aarch64-apple-darwin.tar.gz"
    sha256 "4d774b2d914a11d9ff275e46f72049a9f7b49e0adbc41a35e69574a03b15cf13"
  end

  on_linux do
    # (The voice's sound: the program links ALSA's library, which a Linux without sound may not have.)
    depends_on "alsa-lib"
    on_intel do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.40/kleene-v1.0.40-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "631c1c150962d4072ed9dbd9d7caf02cbe00cbfac0a31bbb477ebec65830aa98"
    end
    on_arm do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.40/kleene-v1.0.40-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "133d75f983afaa5fddb480c6e6b22358043c2a966a008cf053e482bb2cd7e1fa"
    end
  end

  def install
    if OS.linux?
      # (The program finds ALSA's library where Homebrew put it.)
      libexec.install "kleene"
      (bin/"kleene").write_env_script libexec/"kleene", LD_LIBRARY_PATH: "#{Formula["alsa-lib"].opt_lib}${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
    else
      bin.install "kleene"
    end
  end

  def caveats
    <<~EOS
      In a project:  cd <your project> && kleene
      Your Chrome:   kleene browser install
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kleene --version")
  end
end
