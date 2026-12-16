# Written by kleene's release workflow for v1.0.16: do not edit by hand.
class Kleene < Formula
  desc "Coding agent in your terminal that also uses your browser"
  homepage "https://vsdudakov.github.io/kleene/"
  version "1.0.16"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/vsdudakov/kleene/releases/download/v1.0.16/kleene-v1.0.16-aarch64-apple-darwin.tar.gz"
    sha256 "01f5115854f53b7478383ff0f23a42c084fa0f0a5418b4f0c05a30c14e210378"
  end

  on_linux do
    # (The voice's sound: the program links ALSA's library, which a Linux without sound may not have.)
    depends_on "alsa-lib"
    on_intel do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.16/kleene-v1.0.16-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "01e5ddcadcabf10296f5b8f8c7bbbb8da8dd34421d10c98f91aa9816e4f42d76"
    end
    on_arm do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.16/kleene-v1.0.16-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9758c280b4eebeff75bc1c85e1ac076fd7d81f8ba9b94c944d2fa5ebbbd20119"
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
