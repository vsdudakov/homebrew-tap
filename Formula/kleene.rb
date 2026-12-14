# Written by kleene's release workflow for v1.0.3: do not edit by hand.
class Kleene < Formula
  desc "Coding agent in your terminal that also uses your browser"
  homepage "https://vsdudakov.github.io/kleene/"
  version "1.0.3"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/vsdudakov/kleene/releases/download/v1.0.3/kleene-v1.0.3-aarch64-apple-darwin.tar.gz"
    sha256 "d06a4736ace974406fb429b769a350883fb34f293b35ca5849451dcc8a8f897a"
  end

  on_linux do
    # (The voice's sound: the program links ALSA's library, which a Linux without sound may not have.)
    depends_on "alsa-lib"
    on_intel do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.3/kleene-v1.0.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "626d1bdf8062d1dc24d498ffa6f977501284128eed625210cbbb6b108d46e089"
    end
    on_arm do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.3/kleene-v1.0.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b4fe74cebd31fbca63bafb4df54966f1263fc29d680dbfbf9f0b4c0a6de322ac"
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
