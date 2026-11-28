class Starness < Formula
  desc "Statically typechecked Starlark Harel statechart engine"
  homepage "https://github.com/starness-dev/starness"
  version "0.1.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/starness-dev/starness/releases/download/v0.1.2/starness-aarch64-apple-darwin.tar.gz"
      sha256 "83d3a745fc3d11b1da67b11d4f28b8d7725160e87ade789aca0002d6b6450e66"
    end
    on_intel do
      url "https://github.com/starness-dev/starness/releases/download/v0.1.2/starness-x86_64-apple-darwin.tar.gz"
      sha256 "dd5e5269e6c057cc73b35c232c996e4392f0ec8a9145b92739f006d1a621686a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/starness-dev/starness/releases/download/v0.1.2/starness-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6ec1c8d2d1e45a55fb9c942145eab4cffa28847316d4b84cb4489b7ef83ec37a"
    end
    on_intel do
      url "https://github.com/starness-dev/starness/releases/download/v0.1.2/starness-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "eaadb3b18aa5863f6dda290bcbd537ce1b6e8376e700b65363b9b4883cbcbc0d"
    end
  end

  def install
    bin.install "starness"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/starness --version")
  end
end
