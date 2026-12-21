# Written by kleene's release workflow for v1.0.37: do not edit by hand.
class Kleene < Formula
  desc "Coding agent in your terminal that also uses your browser"
  homepage "https://vsdudakov.github.io/kleene/"
  version "1.0.37"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/vsdudakov/kleene/releases/download/v1.0.37/kleene-v1.0.37-aarch64-apple-darwin.tar.gz"
    sha256 "0fbfd3d21e252475bedf1de45569bf6724dc256790d6befc375dc1c5a545b6f7"
  end

  on_linux do
    # (The voice's sound: the program links ALSA's library, which a Linux without sound may not have.)
    depends_on "alsa-lib"
    on_intel do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.37/kleene-v1.0.37-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e0acd0aa9103ee46dfb69b92168e9660ef8ca6581c69bb34726bec54f6651626"
    end
    on_arm do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.37/kleene-v1.0.37-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d1523e83fa739e3b1f5d3a6e2f5d97820524879e99f3d1a592dc7e5aba0ae988"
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
