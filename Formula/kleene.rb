# Written by kleene's release workflow for v1.0.20: do not edit by hand.
class Kleene < Formula
  desc "Coding agent in your terminal that also uses your browser"
  homepage "https://vsdudakov.github.io/kleene/"
  version "1.0.20"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/vsdudakov/kleene/releases/download/v1.0.20/kleene-v1.0.20-aarch64-apple-darwin.tar.gz"
    sha256 "6bebf35549fdd7643dc0a3218eddd24e9a428398e41c69377ae4226a2840447c"
  end

  on_linux do
    # (The voice's sound: the program links ALSA's library, which a Linux without sound may not have.)
    depends_on "alsa-lib"
    on_intel do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.20/kleene-v1.0.20-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cdfb1797b2789b391a10ea966fd21f4f488e6671054e31a2099b00a0b638225d"
    end
    on_arm do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.20/kleene-v1.0.20-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f1b5f29e1ddc7e3adc8deb7d16f58d9af43079ca79babdcaba437a80044781cc"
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
