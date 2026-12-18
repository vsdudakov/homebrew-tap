# Written by kleene's release workflow for v1.0.23: do not edit by hand.
class Kleene < Formula
  desc "Coding agent in your terminal that also uses your browser"
  homepage "https://vsdudakov.github.io/kleene/"
  version "1.0.23"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/vsdudakov/kleene/releases/download/v1.0.23/kleene-v1.0.23-aarch64-apple-darwin.tar.gz"
    sha256 "30a310e9b2fa3bed611c91917eadadd54f30d42f79341538e49af0f57197319c"
  end

  on_linux do
    # (The voice's sound: the program links ALSA's library, which a Linux without sound may not have.)
    depends_on "alsa-lib"
    on_intel do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.23/kleene-v1.0.23-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7efe8b514e1d08bc63847a6e1db6ca18657dcfcd7dfe40063a7784b7018c66dd"
    end
    on_arm do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.23/kleene-v1.0.23-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3bb1179bfd4b44a4283326ef406225f5beb0c63e5f58cc3b670f775f17d2f4a1"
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
