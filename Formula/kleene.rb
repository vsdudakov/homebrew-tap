# Written by kleene's release workflow for v1.0.43: do not edit by hand.
class Kleene < Formula
  desc "Coding agent in your terminal that also uses your browser"
  homepage "https://vsdudakov.github.io/kleene/"
  version "1.0.43"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/vsdudakov/kleene/releases/download/v1.0.43/kleene-v1.0.43-aarch64-apple-darwin.tar.gz"
    sha256 "20a934cf49ae440726191c408c4869b7f23dadaa674e736e25699cf2c0b6fc75"
  end

  on_linux do
    # (The voice's sound: the program links ALSA's library, which a Linux without sound may not have.)
    depends_on "alsa-lib"
    on_intel do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.43/kleene-v1.0.43-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "131a835551247dcd4652cb2b8cf9de19a89721523b673e41de3d26d6f40c827f"
    end
    on_arm do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.43/kleene-v1.0.43-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e607b71ea7d7bc9504eb6322dd29befd07d44ca94978ca19a10ccfe9b946da9a"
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
