class Starness < Formula
  desc "Statically typechecked Starlark Harel statechart engine"
  homepage "https://github.com/starness-dev/starness"
  version "0.4.1-rc1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/starness-dev/starness/releases/download/v0.4.1-rc1/starness-aarch64-apple-darwin.tar.gz"
      sha256 "3fe634c114619b06a8367de629544391cf979a0d23c939d61dfc23ffff80bbf5"
    end
    on_intel do
      url "https://github.com/starness-dev/starness/releases/download/v0.4.1-rc1/starness-x86_64-apple-darwin.tar.gz"
      sha256 "f778dbdbbfd436d2d27ea8b5529a95651d07dfc328b1e8955f36226961bb348d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/starness-dev/starness/releases/download/v0.4.1-rc1/starness-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "deaea5c07472769a2387989d86ed2707f3165d569efb0ab77f734daefccbd1d6"
    end
    on_intel do
      url "https://github.com/starness-dev/starness/releases/download/v0.4.1-rc1/starness-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ba44074049ecd620664f7a3274440dd4e1ed3768e696154373489dfcd1de1bbe"
    end
  end

  def install
    bin.install "starness"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/starness --version")
  end
end
