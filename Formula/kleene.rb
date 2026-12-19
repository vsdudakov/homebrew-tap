# Written by kleene's release workflow for v1.0.27: do not edit by hand.
class Kleene < Formula
  desc "Coding agent in your terminal that also uses your browser"
  homepage "https://vsdudakov.github.io/kleene/"
  version "1.0.27"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/vsdudakov/kleene/releases/download/v1.0.27/kleene-v1.0.27-aarch64-apple-darwin.tar.gz"
    sha256 "4ede869085de0ea3726b725a0a5a0e994e6190d27ff99c32ea5c4317869dcf59"
  end

  on_linux do
    # (The voice's sound: the program links ALSA's library, which a Linux without sound may not have.)
    depends_on "alsa-lib"
    on_intel do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.27/kleene-v1.0.27-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "41e01741e77dd393450cabfa33698879a531a3d67fb6b64afe5a333372e19c84"
    end
    on_arm do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.27/kleene-v1.0.27-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d5b12940045edcbb427fadebfa9e3c69a2ff73bd2ac41a7c1590a7ecfac1a36b"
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
