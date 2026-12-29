# Written by kleene's release workflow for v1.0.49: do not edit by hand.
class Kleene < Formula
  desc "Coding agent in your terminal that also uses your browser"
  homepage "https://vsdudakov.github.io/kleene/"
  version "1.0.49"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/vsdudakov/kleene/releases/download/v1.0.49/kleene-v1.0.49-aarch64-apple-darwin.tar.gz"
    sha256 "8b11f86cdc7259be608da74126f3b3c6090403bcd377a31486ccb48ab83776f0"
  end

  on_linux do
    # (The voice's sound: the program links ALSA's library, which a Linux without sound may not have.)
    depends_on "alsa-lib"
    on_intel do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.49/kleene-v1.0.49-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4beb51b65220b94f825362dfaac349ef6e9f12645040d5ced932c66f18cd9557"
    end
    on_arm do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.49/kleene-v1.0.49-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7cdf03e6207fd5b6b343cced402726700c378cb629d6d26bcdab762a93e0410e"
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
