# Written by kleene's release workflow for v1.0.19: do not edit by hand.
class Kleene < Formula
  desc "Coding agent in your terminal that also uses your browser"
  homepage "https://vsdudakov.github.io/kleene/"
  version "1.0.19"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/vsdudakov/kleene/releases/download/v1.0.19/kleene-v1.0.19-aarch64-apple-darwin.tar.gz"
    sha256 "ac6b0d67d63c4aa8a0ea1e4a2a663e33ccc913db82720f32302c9b0b35eedb14"
  end

  on_linux do
    # (The voice's sound: the program links ALSA's library, which a Linux without sound may not have.)
    depends_on "alsa-lib"
    on_intel do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.19/kleene-v1.0.19-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "93c80023169fe56a1bfe27aca68a19fb64c8ad3cb1c566f3c7fbb4b5e6335bd2"
    end
    on_arm do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.19/kleene-v1.0.19-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fd41ac6c898a8a7bc691b86ece1362a53068529daa2e2071a6796ff64288243d"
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
