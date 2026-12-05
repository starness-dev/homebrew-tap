class Starness < Formula
  desc "Statically typechecked Starlark Harel statechart engine"
  homepage "https://github.com/starness-dev/starness"
  version "0.1.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/starness-dev/starness/releases/download/v0.1.4/starness-aarch64-apple-darwin.tar.gz"
      sha256 "89765ce9ad6ef20905bd25d5d5f04c415f0217561c56863b172ce57502e20b83"
    end
    on_intel do
      url "https://github.com/starness-dev/starness/releases/download/v0.1.4/starness-x86_64-apple-darwin.tar.gz"
      sha256 "8f301ee3893d8e11fd5908b13c4397f6e0f7922826ecc78d1320b8bff9a222e6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/starness-dev/starness/releases/download/v0.1.4/starness-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7c590c8a8c36b29893c39261d38a9a9a2ebb4cacf087a9017c3656e9d32ceb98"
    end
    on_intel do
      url "https://github.com/starness-dev/starness/releases/download/v0.1.4/starness-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6c7766897345a88e21be4c1cf61c8c5805e2a934da79975a21454392b1d92810"
    end
  end

  def install
    bin.install "starness"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/starness --version")
  end
end
