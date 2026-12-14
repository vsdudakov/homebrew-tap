# Written by kleene's release workflow for v1.0.1: do not edit by hand.
class Kleene < Formula
  desc "Coding agent in your terminal that also uses your browser"
  homepage "https://vsdudakov.github.io/kleene/"
  version "1.0.1"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/vsdudakov/kleene/releases/download/v1.0.1/kleene-v1.0.1-aarch64-apple-darwin.tar.gz"
    sha256 "bbb0eb4853d2ceb684c6228a746a5abb6a76cc714edb391ecea0142cffc48191"
  end

  on_linux do
    # (The voice's sound: the program links ALSA's library, which a Linux without sound may not have.)
    depends_on "alsa-lib"
    on_intel do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.1/kleene-v1.0.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "06019f380bc223a88e72700adb775d0bde57bcd9afb30bdaca5ca3c6810aaed8"
    end
    on_arm do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.1/kleene-v1.0.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "44e8c21a8015cf5e7e0d320abde102d903746ef98d73fc4226a497b9beb85c84"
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
