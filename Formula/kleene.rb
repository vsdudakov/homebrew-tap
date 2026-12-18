# Written by kleene's release workflow for v1.0.24: do not edit by hand.
class Kleene < Formula
  desc "Coding agent in your terminal that also uses your browser"
  homepage "https://vsdudakov.github.io/kleene/"
  version "1.0.24"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/vsdudakov/kleene/releases/download/v1.0.24/kleene-v1.0.24-aarch64-apple-darwin.tar.gz"
    sha256 "cf22a8e63cba3b61bda925fe31baa88b9493efae916e224227505c2a731a0b99"
  end

  on_linux do
    # (The voice's sound: the program links ALSA's library, which a Linux without sound may not have.)
    depends_on "alsa-lib"
    on_intel do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.24/kleene-v1.0.24-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d8b030d31b5f71f841cac37faeb98278856a748e645725d97c6439708e912293"
    end
    on_arm do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.24/kleene-v1.0.24-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c592491a7ec138450a524204ff3a5c2fd3dfb800def4f02e67001e82ca8277c7"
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
