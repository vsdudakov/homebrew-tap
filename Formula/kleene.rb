# Written by kleene's release workflow for v1.0.5: do not edit by hand.
class Kleene < Formula
  desc "Coding agent in your terminal that also uses your browser"
  homepage "https://vsdudakov.github.io/kleene/"
  version "1.0.5"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/vsdudakov/kleene/releases/download/v1.0.5/kleene-v1.0.5-aarch64-apple-darwin.tar.gz"
    sha256 "a92289cffe1a7ec16bbfd275b0283312f867439723a6f9da760006cfc4f25158"
  end

  on_linux do
    # (The voice's sound: the program links ALSA's library, which a Linux without sound may not have.)
    depends_on "alsa-lib"
    on_intel do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.5/kleene-v1.0.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4b86dcb17036ffde4e01dacab350943ce286eff3b61420c20e181d49d66de028"
    end
    on_arm do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.5/kleene-v1.0.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "903565c9d19cd2eefb12c786f2197c328bbb1e016985f8cf57cb90992295093a"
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
