# Written by kleene's release workflow for v1.0.6: do not edit by hand.
class Kleene < Formula
  desc "Coding agent in your terminal that also uses your browser"
  homepage "https://vsdudakov.github.io/kleene/"
  version "1.0.6"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/vsdudakov/kleene/releases/download/v1.0.6/kleene-v1.0.6-aarch64-apple-darwin.tar.gz"
    sha256 "b7238409c68320e43bb6545269ca73f71f98dedec6d7a79c471d9b5b15d05cd8"
  end

  on_linux do
    # (The voice's sound: the program links ALSA's library, which a Linux without sound may not have.)
    depends_on "alsa-lib"
    on_intel do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.6/kleene-v1.0.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6f79824c80bd58bc060fdb9980798c5a854c7faf4248c5f09065849035bd431f"
    end
    on_arm do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.6/kleene-v1.0.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7c924d2b61651a4ee48247f70848fe95762b5b35fc2e3a0f6432c31364fc7a97"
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
