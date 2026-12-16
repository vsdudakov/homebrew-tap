# Written by kleene's release workflow for v1.0.13: do not edit by hand.
class Kleene < Formula
  desc "Coding agent in your terminal that also uses your browser"
  homepage "https://vsdudakov.github.io/kleene/"
  version "1.0.13"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/vsdudakov/kleene/releases/download/v1.0.13/kleene-v1.0.13-aarch64-apple-darwin.tar.gz"
    sha256 "d65a12598fc5cef6a902a0690f8adfe7a269bb742fb737f8205242262bef2a2f"
  end

  on_linux do
    # (The voice's sound: the program links ALSA's library, which a Linux without sound may not have.)
    depends_on "alsa-lib"
    on_intel do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.13/kleene-v1.0.13-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "99a5b91c7400abc52f020c53c8831c6409426510a709bf7fcdcc541f4691dafa"
    end
    on_arm do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.13/kleene-v1.0.13-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1352001eb2ea852a074ff174e0bfa2c994b0f13fbbaca2345d37bc828be9a0e8"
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
