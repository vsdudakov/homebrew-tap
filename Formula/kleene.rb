# Written by kleene's release workflow for v1.0.25: do not edit by hand.
class Kleene < Formula
  desc "Coding agent in your terminal that also uses your browser"
  homepage "https://vsdudakov.github.io/kleene/"
  version "1.0.25"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/vsdudakov/kleene/releases/download/v1.0.25/kleene-v1.0.25-aarch64-apple-darwin.tar.gz"
    sha256 "da094808778ca67b4d4e6c3d9ef4e0adc223b027a6dd844103bc8b7afc779c8d"
  end

  on_linux do
    # (The voice's sound: the program links ALSA's library, which a Linux without sound may not have.)
    depends_on "alsa-lib"
    on_intel do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.25/kleene-v1.0.25-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d7ba6dc470b09ef8ba6e3bf8aad14f897f645be816b58495ee0f9c0bf16d0c36"
    end
    on_arm do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.25/kleene-v1.0.25-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "493f76e6ce5499d5519aaa68ba8b9d4709b2bae0efc1a92e4c479818aa4d10c7"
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
