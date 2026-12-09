class Starness < Formula
  desc "Statically typechecked Starlark Harel statechart engine"
  homepage "https://github.com/starness-dev/starness"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/starness-dev/starness/releases/download/v0.2.0/starness-aarch64-apple-darwin.tar.gz"
      sha256 "2f0c4e8bc8e264ab63b9174bbdf3d3bf8fe3c4b2e1754aef156b384f9fb2b7fe"
    end
    on_intel do
      url "https://github.com/starness-dev/starness/releases/download/v0.2.0/starness-x86_64-apple-darwin.tar.gz"
      sha256 "f16b19d0d866adb6062558ee2856cbdd2432a605e180629169eaeb0b90460184"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/starness-dev/starness/releases/download/v0.2.0/starness-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ec73d6c4f1a6cf6daa342f4506e32906e5956813977108bfd98a38fc572f7bd8"
    end
    on_intel do
      url "https://github.com/starness-dev/starness/releases/download/v0.2.0/starness-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "aa16cad16497bd42509bec91385876f7964ee1928fd0ca898387894b97eacdaa"
    end
  end

  def install
    bin.install "starness"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/starness --version")
  end
end
