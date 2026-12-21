# Written by kleene's release workflow for v1.0.41: do not edit by hand.
class Kleene < Formula
  desc "Coding agent in your terminal that also uses your browser"
  homepage "https://vsdudakov.github.io/kleene/"
  version "1.0.41"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/vsdudakov/kleene/releases/download/v1.0.41/kleene-v1.0.41-aarch64-apple-darwin.tar.gz"
    sha256 "1a645e9ece823938f36bf0c292bfcbe7b8eabaddbfcfd687d87aa30118baa7b6"
  end

  on_linux do
    # (The voice's sound: the program links ALSA's library, which a Linux without sound may not have.)
    depends_on "alsa-lib"
    on_intel do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.41/kleene-v1.0.41-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5cab8b9e6b1aa0f83be837426f499c1db4e7b284ab444593aff38e8898c6270b"
    end
    on_arm do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.41/kleene-v1.0.41-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dc9756814c69cb15ee0e6550ed7e6a091068d6dc8fe03703637230ad42f156ea"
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
