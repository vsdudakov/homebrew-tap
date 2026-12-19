# Written by kleene's release workflow for v1.0.28: do not edit by hand.
class Kleene < Formula
  desc "Coding agent in your terminal that also uses your browser"
  homepage "https://vsdudakov.github.io/kleene/"
  version "1.0.28"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/vsdudakov/kleene/releases/download/v1.0.28/kleene-v1.0.28-aarch64-apple-darwin.tar.gz"
    sha256 "4985c4b03e524979a794ef608207271d025082d033c6703f4d4d7aa3d638ec3f"
  end

  on_linux do
    # (The voice's sound: the program links ALSA's library, which a Linux without sound may not have.)
    depends_on "alsa-lib"
    on_intel do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.28/kleene-v1.0.28-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "13bff3f863ea59357b626f3a08767261daf3c5fe0a1e3dfe5ff5efdb15786282"
    end
    on_arm do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.28/kleene-v1.0.28-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e0e2c7d7690e567a27c064bf7badf6ae6ce9e5facb34fdfdaa8f1a13ee03e787"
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
