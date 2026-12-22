# Written by kleene's release workflow for v1.0.44: do not edit by hand.
class Kleene < Formula
  desc "Coding agent in your terminal that also uses your browser"
  homepage "https://vsdudakov.github.io/kleene/"
  version "1.0.44"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/vsdudakov/kleene/releases/download/v1.0.44/kleene-v1.0.44-aarch64-apple-darwin.tar.gz"
    sha256 "19739052f92d75f3fb5f1a3cc96367986e9496afb1e12a1d96f4baadf468d83a"
  end

  on_linux do
    # (The voice's sound: the program links ALSA's library, which a Linux without sound may not have.)
    depends_on "alsa-lib"
    on_intel do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.44/kleene-v1.0.44-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0c3f77b33ac7650dea4d29bd85c049c501cee98f5805a9a8cb0c7cddbc60866a"
    end
    on_arm do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.44/kleene-v1.0.44-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0b08ed4b0a72c0f36b34bc781a8d343c6971ded3b3aa2abfd883261d5c2c7e13"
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
