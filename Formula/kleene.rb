# Written by kleene's release workflow for v1.0.14: do not edit by hand.
class Kleene < Formula
  desc "Coding agent in your terminal that also uses your browser"
  homepage "https://vsdudakov.github.io/kleene/"
  version "1.0.14"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/vsdudakov/kleene/releases/download/v1.0.14/kleene-v1.0.14-aarch64-apple-darwin.tar.gz"
    sha256 "6e3b7137454896b9cc0e5caf67d8c69f9fd8d6b1835635257327780186ad6890"
  end

  on_linux do
    # (The voice's sound: the program links ALSA's library, which a Linux without sound may not have.)
    depends_on "alsa-lib"
    on_intel do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.14/kleene-v1.0.14-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "37db9c9bf3493efcd425f223933925e921064edb59f19f1803ac3a60b5e6f674"
    end
    on_arm do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.14/kleene-v1.0.14-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "122d29bb55c68ededc756f83d0eccfe8a660972f5e03b96cc57b14bdc507aa3a"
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
