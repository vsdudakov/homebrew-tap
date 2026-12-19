# Written by kleene's release workflow for v1.0.31: do not edit by hand.
class Kleene < Formula
  desc "Coding agent in your terminal that also uses your browser"
  homepage "https://vsdudakov.github.io/kleene/"
  version "1.0.31"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/vsdudakov/kleene/releases/download/v1.0.31/kleene-v1.0.31-aarch64-apple-darwin.tar.gz"
    sha256 "52ba39bb11a07d5b4dfc9f881590756afd7d46c8cb955f251ab615b69a73fee2"
  end

  on_linux do
    # (The voice's sound: the program links ALSA's library, which a Linux without sound may not have.)
    depends_on "alsa-lib"
    on_intel do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.31/kleene-v1.0.31-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "71fda2e5499bd0934f5294c2d338c1ae2448aa4b7014803603dc398a0cf220e4"
    end
    on_arm do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.31/kleene-v1.0.31-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8f37d141a79a16e1ab5cad5653af0587d388547a7821c72bc03091729b650fc0"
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
