# Written by kleene's release workflow for v1.0.42: do not edit by hand.
class Kleene < Formula
  desc "Coding agent in your terminal that also uses your browser"
  homepage "https://vsdudakov.github.io/kleene/"
  version "1.0.42"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/vsdudakov/kleene/releases/download/v1.0.42/kleene-v1.0.42-aarch64-apple-darwin.tar.gz"
    sha256 "d76200cde3a1ce3ff6019fa20dc27ae6259fc3ec7c9938e797af1ae215e41dd9"
  end

  on_linux do
    # (The voice's sound: the program links ALSA's library, which a Linux without sound may not have.)
    depends_on "alsa-lib"
    on_intel do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.42/kleene-v1.0.42-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8dc0a5bb68a8212bf2e905617bf28a024a7dc074533b584346f41b1629827e94"
    end
    on_arm do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.42/kleene-v1.0.42-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3385f28bf671c644713107c5cc84180283d3804f80873b9e7bed4093438ef8f4"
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
