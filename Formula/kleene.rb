# Written by kleene's release workflow for v1.0.22: do not edit by hand.
class Kleene < Formula
  desc "Coding agent in your terminal that also uses your browser"
  homepage "https://vsdudakov.github.io/kleene/"
  version "1.0.22"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/vsdudakov/kleene/releases/download/v1.0.22/kleene-v1.0.22-aarch64-apple-darwin.tar.gz"
    sha256 "274d332f9931e2683b2df6916f3899df490d2770d0d47461d4aa65f758bd4045"
  end

  on_linux do
    # (The voice's sound: the program links ALSA's library, which a Linux without sound may not have.)
    depends_on "alsa-lib"
    on_intel do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.22/kleene-v1.0.22-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b27a4dd77ac9cdce265589d4787d5bb3c13a00a1bd6fbf7daca5d853dce164f9"
    end
    on_arm do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.22/kleene-v1.0.22-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "17c2164eb663bd7197a700038e55ed6d29b692f60d037b67ea88adef220e296c"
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
