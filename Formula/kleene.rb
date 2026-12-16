# Written by kleene's release workflow for v1.0.11: do not edit by hand.
class Kleene < Formula
  desc "Coding agent in your terminal that also uses your browser"
  homepage "https://vsdudakov.github.io/kleene/"
  version "1.0.11"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/vsdudakov/kleene/releases/download/v1.0.11/kleene-v1.0.11-aarch64-apple-darwin.tar.gz"
    sha256 "22ff6a20a35db193fcb71654522db12bb6a81c4b079825cec38474b6b2908feb"
  end

  on_linux do
    # (The voice's sound: the program links ALSA's library, which a Linux without sound may not have.)
    depends_on "alsa-lib"
    on_intel do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.11/kleene-v1.0.11-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1fe0e7ee8d0a5c621f3dda2c46272baf60d0a5dc569553446db57ef3e8157d87"
    end
    on_arm do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.11/kleene-v1.0.11-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "03c05d0f425fd2e78d52e16a80b28f451e465a5d11db6d9a640da8dc4043978b"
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
