# Written by kleene's release workflow for v1.0.2: do not edit by hand.
class Kleene < Formula
  desc "Coding agent in your terminal that also uses your browser"
  homepage "https://vsdudakov.github.io/kleene/"
  version "1.0.2"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/vsdudakov/kleene/releases/download/v1.0.2/kleene-v1.0.2-aarch64-apple-darwin.tar.gz"
    sha256 "0dafb38a46e8a438421668e459bd182a70068e5aa387e9f1dd2f26ff3d68eeba"
  end

  on_linux do
    # (The voice's sound: the program links ALSA's library, which a Linux without sound may not have.)
    depends_on "alsa-lib"
    on_intel do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.2/kleene-v1.0.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4d91d001617ca540f5c3f35609ed1da34ed539a230753958dc91018d216de934"
    end
    on_arm do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.2/kleene-v1.0.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5569ade5e8305808fe1d5a5826b059cb07f08fb50da5495444d0d51ecf8f2267"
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
