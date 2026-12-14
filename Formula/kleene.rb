# Written by kleene's release workflow for v1.0.0: do not edit by hand.
class Kleene < Formula
  desc "Coding agent in your terminal that also uses your browser"
  homepage "https://vsdudakov.github.io/kleene/"
  version "1.0.0"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/vsdudakov/kleene/releases/download/v1.0.0/kleene-v1.0.0-aarch64-apple-darwin.tar.gz"
    sha256 "8ebe6341df18c48ad838e4a9f8c298221aeceea31d192672080cb3d2cc723660"
  end

  on_linux do
    # (The voice's sound: the program links ALSA's library, which a Linux without sound may not have.)
    depends_on "alsa-lib"
    on_intel do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.0/kleene-v1.0.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3f2c59aca85d51f85d24548c8c80054d9725bbcfafad0ac948ccde20bea3f22c"
    end
    on_arm do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.0/kleene-v1.0.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7bfd7df8034121bbe6f45830fae44dc05cfd4866a5a7d2a708c2343f7a31aa6c"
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
