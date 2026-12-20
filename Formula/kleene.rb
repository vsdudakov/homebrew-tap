# Written by kleene's release workflow for v1.0.35: do not edit by hand.
class Kleene < Formula
  desc "Coding agent in your terminal that also uses your browser"
  homepage "https://vsdudakov.github.io/kleene/"
  version "1.0.35"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/vsdudakov/kleene/releases/download/v1.0.35/kleene-v1.0.35-aarch64-apple-darwin.tar.gz"
    sha256 "6d6004b95826d24e3e659b1fe52b8947ef739a2f276cb5650453f530b7a7f01f"
  end

  on_linux do
    # (The voice's sound: the program links ALSA's library, which a Linux without sound may not have.)
    depends_on "alsa-lib"
    on_intel do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.35/kleene-v1.0.35-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9f0d0db2477634f7d14c4529475963e5d1ad080e90b4de3ecb146f659d19ed9a"
    end
    on_arm do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.35/kleene-v1.0.35-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e54db6e49ddc91d60f67fb4d8408845eb6354e9b4c7dbfee5ae4d723be2c6490"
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
