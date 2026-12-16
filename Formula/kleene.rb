# Written by kleene's release workflow for v1.0.15: do not edit by hand.
class Kleene < Formula
  desc "Coding agent in your terminal that also uses your browser"
  homepage "https://vsdudakov.github.io/kleene/"
  version "1.0.15"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/vsdudakov/kleene/releases/download/v1.0.15/kleene-v1.0.15-aarch64-apple-darwin.tar.gz"
    sha256 "3b0dd835674ee8fb5f45713b1a71d2e9755e74d66fe77d8ded7f288a2e7e2c1c"
  end

  on_linux do
    # (The voice's sound: the program links ALSA's library, which a Linux without sound may not have.)
    depends_on "alsa-lib"
    on_intel do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.15/kleene-v1.0.15-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "57b32f803cdf5776d08ae3bc19e90538fe0d937c2b3dfa06c856e4455f3b3cb3"
    end
    on_arm do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.15/kleene-v1.0.15-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8f8c0ed4bd03f58ee25f6132574af1c814bee214e67ab873e9a314c332963ae3"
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
