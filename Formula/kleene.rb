# Written by kleene's release workflow for v1.0.48: do not edit by hand.
class Kleene < Formula
  desc "Coding agent in your terminal that also uses your browser"
  homepage "https://vsdudakov.github.io/kleene/"
  version "1.0.48"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/vsdudakov/kleene/releases/download/v1.0.48/kleene-v1.0.48-aarch64-apple-darwin.tar.gz"
    sha256 "595bb017c2278294235c6b9b8f956887f56efc9b54ee133062da322ce97ad7b8"
  end

  on_linux do
    # (The voice's sound: the program links ALSA's library, which a Linux without sound may not have.)
    depends_on "alsa-lib"
    on_intel do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.48/kleene-v1.0.48-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f62a1a48e754cd906e03ad52e81b948fbda3de6b3d3472ed61c2da74ae3bdd01"
    end
    on_arm do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.48/kleene-v1.0.48-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ed38e7bbaabd23377a2e6bc46570107e0083da766e52ec9500558a997a73034c"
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
