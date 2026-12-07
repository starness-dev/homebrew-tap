class Starness < Formula
  desc "Statically typechecked Starlark Harel statechart engine"
  homepage "https://github.com/starness-dev/starness"
  version "0.1.8"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/starness-dev/starness/releases/download/v0.1.8/starness-aarch64-apple-darwin.tar.gz"
      sha256 "c1ff1919addd2f923e1bf17f0a5808ead20c2872464a4be3cb8535ab575c5b0f"
    end
    on_intel do
      url "https://github.com/starness-dev/starness/releases/download/v0.1.8/starness-x86_64-apple-darwin.tar.gz"
      sha256 "da59be95c7e22e818815ad58c0f180ed8de32536641ba0dd7c84204125c19e1a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/starness-dev/starness/releases/download/v0.1.8/starness-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f2f9899255d45475e7aa5bf29fda3ffa8034f4a90f2e0e80cf742adb7559f2b6"
    end
    on_intel do
      url "https://github.com/starness-dev/starness/releases/download/v0.1.8/starness-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "63bf767b06921cca2ee70ed690afb653f0a7b287896849eab41b4639eb0efadb"
    end
  end

  def install
    bin.install "starness"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/starness --version")
  end
end
