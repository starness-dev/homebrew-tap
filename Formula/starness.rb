class Starness < Formula
  desc "Statically typechecked Starlark Harel statechart engine"
  homepage "https://github.com/starness-dev/starness"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/starness-dev/starness/releases/download/v0.3.0/starness-aarch64-apple-darwin.tar.gz"
      sha256 "17bb70720aaffa6d6e100498e5b26e614def3eadca2ec55eeff1cbd35370c665"
    end
    on_intel do
      url "https://github.com/starness-dev/starness/releases/download/v0.3.0/starness-x86_64-apple-darwin.tar.gz"
      sha256 "26a3e64d5886743cd16ad5e1b34fe0f8ffdbfee223412529f99955396744ad89"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/starness-dev/starness/releases/download/v0.3.0/starness-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0d9237cf9fb8b990dcb9a297cc722f256b5e09ec81ffb174cb543882877b7cd4"
    end
    on_intel do
      url "https://github.com/starness-dev/starness/releases/download/v0.3.0/starness-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fd2b314ea79470725bacda6a57f10eb21c6dd1c52e47c7aed1847902b61dbe7e"
    end
  end

  def install
    bin.install "starness"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/starness --version")
  end
end
