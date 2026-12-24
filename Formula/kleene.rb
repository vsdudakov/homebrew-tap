# Written by kleene's release workflow for v1.0.47: do not edit by hand.
class Kleene < Formula
  desc "Coding agent in your terminal that also uses your browser"
  homepage "https://vsdudakov.github.io/kleene/"
  version "1.0.47"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/vsdudakov/kleene/releases/download/v1.0.47/kleene-v1.0.47-aarch64-apple-darwin.tar.gz"
    sha256 "23f94c3dd7a3494f900565921093781ae3b78a0cd9af327c1adc2fb10a58533c"
  end

  on_linux do
    # (The voice's sound: the program links ALSA's library, which a Linux without sound may not have.)
    depends_on "alsa-lib"
    on_intel do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.47/kleene-v1.0.47-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f40943789a9bc17ebc8ee348750dea2a02a4830eebda2ece2d18f78755d86e5c"
    end
    on_arm do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.47/kleene-v1.0.47-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e075fdeae912c579dd1d650cf6b332f436ad7e4ca05fe8b4217704635c3c2f25"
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
