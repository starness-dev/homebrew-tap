class Starness < Formula
  desc "Statically typechecked Starlark Harel statechart engine"
  homepage "https://github.com/starness-dev/starness"
  version "0.2.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/starness-dev/starness/releases/download/v0.2.2/starness-aarch64-apple-darwin.tar.gz"
      sha256 "95afdfc16697b438ea7cca3779367aa6c0fe7a1da65274d5b7280fd545f1acc3"
    end
    on_intel do
      url "https://github.com/starness-dev/starness/releases/download/v0.2.2/starness-x86_64-apple-darwin.tar.gz"
      sha256 "21baa3036aa229c92e1c72fe17636e78b505c3b6344ce2c2b4d6fd5517929514"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/starness-dev/starness/releases/download/v0.2.2/starness-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7a48c6739cf670e7aab624888568f3b8461c659455056ce88d7960803a72c296"
    end
    on_intel do
      url "https://github.com/starness-dev/starness/releases/download/v0.2.2/starness-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "17a6f276284623ee4f5b30de5d3d3593b7237bd4783ec72040f180e726081c49"
    end
  end

  def install
    bin.install "starness"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/starness --version")
  end
end
