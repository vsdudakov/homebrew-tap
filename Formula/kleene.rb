# Written by kleene's release workflow for v1.0.12: do not edit by hand.
class Kleene < Formula
  desc "Coding agent in your terminal that also uses your browser"
  homepage "https://vsdudakov.github.io/kleene/"
  version "1.0.12"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/vsdudakov/kleene/releases/download/v1.0.12/kleene-v1.0.12-aarch64-apple-darwin.tar.gz"
    sha256 "ef629a056cc491775ac2d9c49d89df13879c78cfa2853375f105cf19db971a90"
  end

  on_linux do
    # (The voice's sound: the program links ALSA's library, which a Linux without sound may not have.)
    depends_on "alsa-lib"
    on_intel do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.12/kleene-v1.0.12-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "00970fa52c62080c1426739e4cf0e594e2ba089cb62840c91f4cc12b8be7a4a7"
    end
    on_arm do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.12/kleene-v1.0.12-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f39e7c6cb16bbb9b52efbf64964c14cac1b881d5cd8866e1f24db8f64eb66354"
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
