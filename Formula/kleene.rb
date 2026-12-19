# Written by kleene's release workflow for v1.0.30: do not edit by hand.
class Kleene < Formula
  desc "Coding agent in your terminal that also uses your browser"
  homepage "https://vsdudakov.github.io/kleene/"
  version "1.0.30"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/vsdudakov/kleene/releases/download/v1.0.30/kleene-v1.0.30-aarch64-apple-darwin.tar.gz"
    sha256 "f4b7e3a2d8c851d41b3e31b3538fdafa7e64b3509dab4ba6858ec06820bedf75"
  end

  on_linux do
    # (The voice's sound: the program links ALSA's library, which a Linux without sound may not have.)
    depends_on "alsa-lib"
    on_intel do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.30/kleene-v1.0.30-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "066bade9725a713f64fd8e0ec55f7fe51f0bc4e76cad8b79a584034bda85da1b"
    end
    on_arm do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.30/kleene-v1.0.30-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "01dba09d506d0e53b65e2625b22525684a45c275a0bd5c06b287da5a7ad11258"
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
