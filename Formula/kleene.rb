# Written by kleene's release workflow for v1.0.17: do not edit by hand.
class Kleene < Formula
  desc "Coding agent in your terminal that also uses your browser"
  homepage "https://vsdudakov.github.io/kleene/"
  version "1.0.17"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/vsdudakov/kleene/releases/download/v1.0.17/kleene-v1.0.17-aarch64-apple-darwin.tar.gz"
    sha256 "b8af14b6a0450582ba6a6524b3fbadc9f56c02d0cb0d1bb6555c97f28639fd8a"
  end

  on_linux do
    # (The voice's sound: the program links ALSA's library, which a Linux without sound may not have.)
    depends_on "alsa-lib"
    on_intel do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.17/kleene-v1.0.17-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fbb8611f03856e123e32c239a0a7d0b45ca53051724a791b055e1cdba6e4a613"
    end
    on_arm do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.17/kleene-v1.0.17-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a871376720814cffc03e08fbc6078b1aa986871f376a152a4ef0d357b737469b"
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
