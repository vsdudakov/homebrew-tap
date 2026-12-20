# Written by kleene's release workflow for v1.0.33: do not edit by hand.
class Kleene < Formula
  desc "Coding agent in your terminal that also uses your browser"
  homepage "https://vsdudakov.github.io/kleene/"
  version "1.0.33"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/vsdudakov/kleene/releases/download/v1.0.33/kleene-v1.0.33-aarch64-apple-darwin.tar.gz"
    sha256 "362c986eb9a930f1326ed8b762a2bf0d1c8c06c5aa9718d18b5042838b6e97f4"
  end

  on_linux do
    # (The voice's sound: the program links ALSA's library, which a Linux without sound may not have.)
    depends_on "alsa-lib"
    on_intel do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.33/kleene-v1.0.33-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "674217f3a210273d3dee6700af6de38e1babfd63274c2237d65d977ffebba73d"
    end
    on_arm do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.33/kleene-v1.0.33-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "de4286c3b18a48a1bdc7951e0156a1821ba44e909eb5a7f162002ea7ebfcc8a4"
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
