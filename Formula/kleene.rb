# Written by kleene's release workflow for v1.0.18: do not edit by hand.
class Kleene < Formula
  desc "Coding agent in your terminal that also uses your browser"
  homepage "https://vsdudakov.github.io/kleene/"
  version "1.0.18"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/vsdudakov/kleene/releases/download/v1.0.18/kleene-v1.0.18-aarch64-apple-darwin.tar.gz"
    sha256 "5de233b7f5efe58bbfd3932fdcbcf526262d0b5409c4768ca09d12b2659d8862"
  end

  on_linux do
    # (The voice's sound: the program links ALSA's library, which a Linux without sound may not have.)
    depends_on "alsa-lib"
    on_intel do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.18/kleene-v1.0.18-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cd0c40ea32e263b68b254135e0c42147bc74fcb2a19e68ca027353efc6911449"
    end
    on_arm do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.18/kleene-v1.0.18-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c0a20d74e99a39ec9c7f36644233f8275e0a33f64f504cb86ad27749bfe15b9a"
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
