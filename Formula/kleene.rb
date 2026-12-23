# Written by kleene's release workflow for v1.0.45: do not edit by hand.
class Kleene < Formula
  desc "Coding agent in your terminal that also uses your browser"
  homepage "https://vsdudakov.github.io/kleene/"
  version "1.0.45"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/vsdudakov/kleene/releases/download/v1.0.45/kleene-v1.0.45-aarch64-apple-darwin.tar.gz"
    sha256 "01e227bdcd55c27045154e8c082b6cca0398d8479ba57301328fc7b294f0fd52"
  end

  on_linux do
    # (The voice's sound: the program links ALSA's library, which a Linux without sound may not have.)
    depends_on "alsa-lib"
    on_intel do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.45/kleene-v1.0.45-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "962f87b6091674c1d4759de10eb3311fe984c97228f07b01c0ad5ec2fc9a39f7"
    end
    on_arm do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.45/kleene-v1.0.45-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "09a9975815b6bc5e7ab53ae528bf4d1fe9173dd81e21fcf1bcc7529784846d6d"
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
