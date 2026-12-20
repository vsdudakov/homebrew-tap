# Written by kleene's release workflow for v1.0.36: do not edit by hand.
class Kleene < Formula
  desc "Coding agent in your terminal that also uses your browser"
  homepage "https://vsdudakov.github.io/kleene/"
  version "1.0.36"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/vsdudakov/kleene/releases/download/v1.0.36/kleene-v1.0.36-aarch64-apple-darwin.tar.gz"
    sha256 "b33eb399ab48763b83e7ad92e7786c54935675bdab7ec54c72fe9f410462c55a"
  end

  on_linux do
    # (The voice's sound: the program links ALSA's library, which a Linux without sound may not have.)
    depends_on "alsa-lib"
    on_intel do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.36/kleene-v1.0.36-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0e0b1dfbf986a5edeb0927c1a964680c4d79bcabd492340c3e83a95c392dbe2c"
    end
    on_arm do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.36/kleene-v1.0.36-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dd0c43f1b3d320139e7eb27190b2fed848d41247c4c18532d8a1a7e91db119b4"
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
