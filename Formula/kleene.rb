# Written by kleene's release workflow for v1.0.46: do not edit by hand.
class Kleene < Formula
  desc "Coding agent in your terminal that also uses your browser"
  homepage "https://vsdudakov.github.io/kleene/"
  version "1.0.46"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/vsdudakov/kleene/releases/download/v1.0.46/kleene-v1.0.46-aarch64-apple-darwin.tar.gz"
    sha256 "d99ad3410f17058c3f9f7e1b91dc44474619767a9bb0e25c41f2f662d7275c40"
  end

  on_linux do
    # (The voice's sound: the program links ALSA's library, which a Linux without sound may not have.)
    depends_on "alsa-lib"
    on_intel do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.46/kleene-v1.0.46-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "acbbb4f3318550c3f94bd83f41a8790b970a66d61e57ee760073ea4b3787807b"
    end
    on_arm do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.46/kleene-v1.0.46-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "328d90b58440927ea86eb57d4c7a3d5d49c704bd828a8326351e9202cd053269"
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
