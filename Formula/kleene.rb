# Written by kleene's release workflow for v1.0.32: do not edit by hand.
class Kleene < Formula
  desc "Coding agent in your terminal that also uses your browser"
  homepage "https://vsdudakov.github.io/kleene/"
  version "1.0.32"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/vsdudakov/kleene/releases/download/v1.0.32/kleene-v1.0.32-aarch64-apple-darwin.tar.gz"
    sha256 "81a6345386c4f87030e09e2746c2bf2380c5fb34adfa788ae2618c405def4bd0"
  end

  on_linux do
    # (The voice's sound: the program links ALSA's library, which a Linux without sound may not have.)
    depends_on "alsa-lib"
    on_intel do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.32/kleene-v1.0.32-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "aeee3b56236e416add251cad92dcbdbae96962a1ca6fbc4e4af34e555f3033c1"
    end
    on_arm do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.32/kleene-v1.0.32-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b9edbb79975e1aa7e8a32825308febc2e55101685fe2c098553cbb668e4439c5"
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
