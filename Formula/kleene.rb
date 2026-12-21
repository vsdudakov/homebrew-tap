# Written by kleene's release workflow for v1.0.39: do not edit by hand.
class Kleene < Formula
  desc "Coding agent in your terminal that also uses your browser"
  homepage "https://vsdudakov.github.io/kleene/"
  version "1.0.39"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/vsdudakov/kleene/releases/download/v1.0.39/kleene-v1.0.39-aarch64-apple-darwin.tar.gz"
    sha256 "b172619dd52f1b4ad42e0fd680c6de418fcd7ac4013560cb8596129ec7fd5ed4"
  end

  on_linux do
    # (The voice's sound: the program links ALSA's library, which a Linux without sound may not have.)
    depends_on "alsa-lib"
    on_intel do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.39/kleene-v1.0.39-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2a410cd86672e243db5b840bebf45bff1092917a74af3b6d66417d86af3772cd"
    end
    on_arm do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.39/kleene-v1.0.39-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4924df1981ca32cc5f93e9b5a181f02061f5b5bfdd9de5cd1eeba53305b9fa9f"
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
