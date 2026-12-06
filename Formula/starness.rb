class Starness < Formula
  desc "Statically typechecked Starlark Harel statechart engine"
  homepage "https://github.com/starness-dev/starness"
  version "0.1.7"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/starness-dev/starness/releases/download/v0.1.7/starness-aarch64-apple-darwin.tar.gz"
      sha256 "3ad587e6a03e625972b8b0d1bb265264b4b53d1d390975d02e7b318555bceaf6"
    end
    on_intel do
      url "https://github.com/starness-dev/starness/releases/download/v0.1.7/starness-x86_64-apple-darwin.tar.gz"
      sha256 "393daa8b1376c36ceacd26fd22452dee4fe69333b59c7f48475c3fa65d2f022d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/starness-dev/starness/releases/download/v0.1.7/starness-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "377ba728b3e6f91be569eb738779797c15df446054daee04ab68fada5d1e8686"
    end
    on_intel do
      url "https://github.com/starness-dev/starness/releases/download/v0.1.7/starness-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7293f911be2508595e33bff5ae6db2c3d5bf58c3da4ca7af7284e3146310532f"
    end
  end

  def install
    bin.install "starness"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/starness --version")
  end
end
