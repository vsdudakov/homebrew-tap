# Written by kleene's release workflow for v1.0.21: do not edit by hand.
class Kleene < Formula
  desc "Coding agent in your terminal that also uses your browser"
  homepage "https://vsdudakov.github.io/kleene/"
  version "1.0.21"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/vsdudakov/kleene/releases/download/v1.0.21/kleene-v1.0.21-aarch64-apple-darwin.tar.gz"
    sha256 "d6a3acc91a80b9cd465b85ccd2ad3f399cf86e7b9e68dfc3648f75129ff83fba"
  end

  on_linux do
    # (The voice's sound: the program links ALSA's library, which a Linux without sound may not have.)
    depends_on "alsa-lib"
    on_intel do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.21/kleene-v1.0.21-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c287f7c38b324de57259a3a0b78e5cd17ef17ce412ae2c3c2144f6e39912cca6"
    end
    on_arm do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.21/kleene-v1.0.21-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "39c80e37acdc2a7a9dfb24ff707ec59df695313b92f02ea28702612425605831"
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
