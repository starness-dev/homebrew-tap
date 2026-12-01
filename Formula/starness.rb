class Starness < Formula
  desc "Statically typechecked Starlark Harel statechart engine"
  homepage "https://github.com/starness-dev/starness"
  version "0.1.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/starness-dev/starness/releases/download/v0.1.3/starness-aarch64-apple-darwin.tar.gz"
      sha256 "63b2ab6b0fb3234f72241077bc86b75be9ac650b6955603e998a08912cfea6ac"
    end
    on_intel do
      url "https://github.com/starness-dev/starness/releases/download/v0.1.3/starness-x86_64-apple-darwin.tar.gz"
      sha256 "3e0a78a2b3d64c12d46cee2bc57c62f517cc1784f5a2128e249afd7501a4c0ac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/starness-dev/starness/releases/download/v0.1.3/starness-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3df7625fe3a85234a4389d8edfba6488e6ebe7a4a378ff379c6084d59deca847"
    end
    on_intel do
      url "https://github.com/starness-dev/starness/releases/download/v0.1.3/starness-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fc615adba06430d3b356c30e41553696d93a7fbd402f5ed4f1c4656f28c47c9a"
    end
  end

  def install
    bin.install "starness"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/starness --version")
  end
end
