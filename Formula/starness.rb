class Starness < Formula
  desc "Statically typechecked Starlark Harel statechart engine"
  homepage "https://github.com/starness-dev/starness"
  version "0.4.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/starness-dev/starness/releases/download/v0.4.0/starness-aarch64-apple-darwin.tar.gz"
      sha256 "b4eb5c766f23bf3beb6f273218529a3f104339fe5f587ea76ec0c5058a501681"
    end
    on_intel do
      url "https://github.com/starness-dev/starness/releases/download/v0.4.0/starness-x86_64-apple-darwin.tar.gz"
      sha256 "f89c8b307fecf3a8148cdb6c3cb9355c7afb4cc067c333e9b0b25b576b872262"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/starness-dev/starness/releases/download/v0.4.0/starness-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b6cc88f393f98938580c3f54c57631659a730eb69e8bebb513d41acacd6e5058"
    end
    on_intel do
      url "https://github.com/starness-dev/starness/releases/download/v0.4.0/starness-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "04dc48ece191f5ac8f3f41231c0de8f14fa505809a7408ad8aa1103908014ccf"
    end
  end

  def install
    bin.install "starness"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/starness --version")
  end
end
