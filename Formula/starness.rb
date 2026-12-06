class Starness < Formula
  desc "Statically typechecked Starlark Harel statechart engine"
  homepage "https://github.com/starness-dev/starness"
  version "0.1.6"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/starness-dev/starness/releases/download/v0.1.6/starness-aarch64-apple-darwin.tar.gz"
      sha256 "fa41644433bbd084fb15d6a2f3b1031d98972f931f1ced8733038e4023503c8c"
    end
    on_intel do
      url "https://github.com/starness-dev/starness/releases/download/v0.1.6/starness-x86_64-apple-darwin.tar.gz"
      sha256 "a9895eb8a07b1bbfa8cd81a2ae168dc0fba9e0d72f33282f29d02f4a34423593"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/starness-dev/starness/releases/download/v0.1.6/starness-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "06a233856325c0764c2af9abe9dbbd9b4be656dfaf870a8e5981719e7efa3839"
    end
    on_intel do
      url "https://github.com/starness-dev/starness/releases/download/v0.1.6/starness-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4aba55d23f5eae04829f419225fafb7cfaa75af0d4d80b85aa29d30c2a51d9d1"
    end
  end

  def install
    bin.install "starness"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/starness --version")
  end
end
