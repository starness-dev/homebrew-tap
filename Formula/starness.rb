class Starness < Formula
  desc "Statically typechecked Starlark Harel statechart engine"
  homepage "https://github.com/starness-dev/starness"
  version "0.1.5"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/starness-dev/starness/releases/download/v0.1.5/starness-aarch64-apple-darwin.tar.gz"
      sha256 "36e4c9b64bc620fee4249d4508eed931251f4393c85c5b5cdf59ba9392650866"
    end
    on_intel do
      url "https://github.com/starness-dev/starness/releases/download/v0.1.5/starness-x86_64-apple-darwin.tar.gz"
      sha256 "30791526426c976d9a1142e91b024fa9030b45c0ccf478f8aa68bf9708cc3f32"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/starness-dev/starness/releases/download/v0.1.5/starness-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4a4cb195813e593c8aa28268c0497f841ab8c9c86f586f6a14d8c86a1afebe45"
    end
    on_intel do
      url "https://github.com/starness-dev/starness/releases/download/v0.1.5/starness-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e12ba90684dd47f517934a75bc55536027940c35f4def52aa1d6633ad5fa92ea"
    end
  end

  def install
    bin.install "starness"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/starness --version")
  end
end
