# Written by kleene's release workflow for v1.0.29: do not edit by hand.
class Kleene < Formula
  desc "Coding agent in your terminal that also uses your browser"
  homepage "https://vsdudakov.github.io/kleene/"
  version "1.0.29"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/vsdudakov/kleene/releases/download/v1.0.29/kleene-v1.0.29-aarch64-apple-darwin.tar.gz"
    sha256 "2a499e48d4e8a7256c54d40712129f3a142244bc8a2d9eecb428137d337497c3"
  end

  on_linux do
    # (The voice's sound: the program links ALSA's library, which a Linux without sound may not have.)
    depends_on "alsa-lib"
    on_intel do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.29/kleene-v1.0.29-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a0d270228ae174db15cf4d3f6cd29eb3816178c2496f1d121cd3b6f0e103282c"
    end
    on_arm do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.29/kleene-v1.0.29-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3600fbceceb38602f743a687d62944c965b81d750c0b62d12a57e4af3c9faa93"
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
