class Starness < Formula
  desc "Statically typechecked Starlark Harel statechart engine"
  homepage "https://github.com/starness-dev/starness"
  version "0.2.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/starness-dev/starness/releases/download/v0.2.1/starness-aarch64-apple-darwin.tar.gz"
      sha256 "0885b898c075cf2df45fe32126d3e2e6c2ba43cc7c1430040a0bdff9513d808b"
    end
    on_intel do
      url "https://github.com/starness-dev/starness/releases/download/v0.2.1/starness-x86_64-apple-darwin.tar.gz"
      sha256 "de57dbad2e64932468225fc3677ca28d62826f548ca8a87985048d841ef07d0a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/starness-dev/starness/releases/download/v0.2.1/starness-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8b80649ba370381567e43ff6647a47341440272fbf0b461d2545d9f9c4553c9d"
    end
    on_intel do
      url "https://github.com/starness-dev/starness/releases/download/v0.2.1/starness-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dfc104fdedbbfe6c66cd7cf864da6d25f0f89fc393f845c90610207e4feaed1a"
    end
  end

  def install
    bin.install "starness"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/starness --version")
  end
end
