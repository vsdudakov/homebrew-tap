# Written by kleene's release workflow for v1.0.10: do not edit by hand.
class Kleene < Formula
  desc "Coding agent in your terminal that also uses your browser"
  homepage "https://vsdudakov.github.io/kleene/"
  version "1.0.10"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/vsdudakov/kleene/releases/download/v1.0.10/kleene-v1.0.10-aarch64-apple-darwin.tar.gz"
    sha256 "5a61e462c1f28a53b1303499fa5456834bedbe32c522aa791014b2b4d40147e3"
  end

  on_linux do
    # (The voice's sound: the program links ALSA's library, which a Linux without sound may not have.)
    depends_on "alsa-lib"
    on_intel do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.10/kleene-v1.0.10-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c2eea831e21788bc414c40b49c6f01eef3b6bd2b3bbcc6c99299b964a4b505d6"
    end
    on_arm do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.10/kleene-v1.0.10-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5e5adcd12931591fc1f2ec8081aa389604af946045dc494e8dddda16c04a66b6"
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
