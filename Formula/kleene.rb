# Written by kleene's release workflow for v1.0.26: do not edit by hand.
class Kleene < Formula
  desc "Coding agent in your terminal that also uses your browser"
  homepage "https://vsdudakov.github.io/kleene/"
  version "1.0.26"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/vsdudakov/kleene/releases/download/v1.0.26/kleene-v1.0.26-aarch64-apple-darwin.tar.gz"
    sha256 "1e318d0d3cf33cdcc9f41c0dba3714086dcb4d4f76a11220b876798346b51c4f"
  end

  on_linux do
    # (The voice's sound: the program links ALSA's library, which a Linux without sound may not have.)
    depends_on "alsa-lib"
    on_intel do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.26/kleene-v1.0.26-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "13a0cf662ff5c2387de4a76112a4740864c606bd7f30d27702e9762f8dd7ce82"
    end
    on_arm do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.26/kleene-v1.0.26-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5020ddced7613feaf4d4782750eb4a44e516f7a427e7e32c23e90f8698fa2224"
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
