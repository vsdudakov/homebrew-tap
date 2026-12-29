# Written by kleene's release workflow for v1.0.50: do not edit by hand.
class Kleene < Formula
  desc "Coding agent in your terminal that also uses your browser"
  homepage "https://vsdudakov.github.io/kleene/"
  version "1.0.50"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/vsdudakov/kleene/releases/download/v1.0.50/kleene-v1.0.50-aarch64-apple-darwin.tar.gz"
    sha256 "c9fc3e75213c93125343ccce354214edb85ca5fafae3458568baffe7da5c180d"
  end

  on_linux do
    # (The voice's sound: the program links ALSA's library, which a Linux without sound may not have.)
    depends_on "alsa-lib"
    on_intel do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.50/kleene-v1.0.50-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a51f50608fd3b7192277547899ace159ba15ed556cca85be371438d58df3994e"
    end
    on_arm do
      url "https://github.com/vsdudakov/kleene/releases/download/v1.0.50/kleene-v1.0.50-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6dd69f69502dc78d1ea7d40d76e552f13ada6e36bd57fcf3d7ea81b55cfe91a6"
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
