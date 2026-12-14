# Written by kleene's release workflow for v1.0.7: do not edit by hand.
class Kleene < Formula
  desc "Coding agent in your terminal that also uses your browser"
  homepage "https://vsdudakov.github.io/kleene/"
  version "1.0.7"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/vsdudakov/kleene/releases/download/v1.0.7/kleene-v1.0.7-aarch64-apple-darwin.tar.gz"
    sha256 "a0a7d0ecdabe363a005bf9782a6bfacc67712cf9ab2743355ca20f565cf53219"
  end

  on_linux do
    # (The voice's sound: the program links ALSA's library, which a Linux without sound may not have.)
    depends_on "alsa-lib"
    on_intel do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.7/kleene-v1.0.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "eec41c3f54d8e7942811fde6259eae85d8bfa03d4e36e0b7cbd633abaff3b68b"
    end
    on_arm do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.7/kleene-v1.0.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7eb5be56ff757201a098a3c45eb71c1bf6ce816dac76e84daada00e805ef1035"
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
