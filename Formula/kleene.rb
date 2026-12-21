# Written by kleene's release workflow for v1.0.38: do not edit by hand.
class Kleene < Formula
  desc "Coding agent in your terminal that also uses your browser"
  homepage "https://vsdudakov.github.io/kleene/"
  version "1.0.38"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/vsdudakov/kleene/releases/download/v1.0.38/kleene-v1.0.38-aarch64-apple-darwin.tar.gz"
    sha256 "4231597d7dcd227ce33f0b557fda6b8a77820746b0ed85aec98fd675c1d1af8e"
  end

  on_linux do
    # (The voice's sound: the program links ALSA's library, which a Linux without sound may not have.)
    depends_on "alsa-lib"
    on_intel do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.38/kleene-v1.0.38-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ea0a7675615b4cd7d515673cccae3b299520240a307d16b33387fb68160a38d3"
    end
    on_arm do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.38/kleene-v1.0.38-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e811ee6a4908aa3ff21599fcb889dfd779251230a2748689774b3ffdef0450d9"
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
