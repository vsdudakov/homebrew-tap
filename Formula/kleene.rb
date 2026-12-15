# Written by kleene's release workflow for v1.0.8: do not edit by hand.
class Kleene < Formula
  desc "Coding agent in your terminal that also uses your browser"
  homepage "https://vsdudakov.github.io/kleene/"
  version "1.0.8"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/vsdudakov/kleene/releases/download/v1.0.8/kleene-v1.0.8-aarch64-apple-darwin.tar.gz"
    sha256 "1c9c42ae0068794a8b612565b725e0c01ce6000631a50f0fc3303f416d62d547"
  end

  on_linux do
    # (The voice's sound: the program links ALSA's library, which a Linux without sound may not have.)
    depends_on "alsa-lib"
    on_intel do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.8/kleene-v1.0.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "abfab50a9835d042b80e5e955d954dc5e919d27575d448096e9715257b8e7b1d"
    end
    on_arm do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.8/kleene-v1.0.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8e9c44f83f240011ef8a268d6981589d868fc6a542392e5ead19ff83f2261e18"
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
