class BuckleAT223 < Formula
  desc "Lightweight bootstrapping of servers, with amazing observability and"
  homepage "http://buckle.sierrasoftworks.com/"
  version "2.23.0"
  license "MIT"
  keg_only :versioned_formula

  on_macos do
    on_arm do
      # tap:darwin-arm64
      url "https://github.com/SierraSoftworks/buckle/releases/download/v2.23.0/buckle-darwin-arm64"
      sha256 "9f635262e1c0c8409e7ecf9a64005f252df598e6758ea5c9e6842ca8b330c498"
    end
    on_intel do
      # tap:darwin-amd64
      url "https://github.com/SierraSoftworks/buckle/releases/download/v2.23.0/buckle-darwin-amd64"
      sha256 "93eb72dc52682eaf5e92d9d58b1a738c34e4d8a8d44a05e1f70b3e27f2dc8116"
    end
  end

  on_linux do
    on_arm do
      # tap:linux-arm64
      url "https://github.com/SierraSoftworks/buckle/releases/download/v2.23.0/buckle-linux-arm64"
      sha256 "9940c45a9e228b83566ff2cd1a56dfa42b0256fd28ee0610cff584c9c1b970b6"
    end
    on_intel do
      # tap:linux-amd64
      url "https://github.com/SierraSoftworks/buckle/releases/download/v2.23.0/buckle-linux-amd64"
      sha256 "576fec81523b896bef15fec6e06b2f4bc3593d7feca03aadf0b9cb8a1b6866f0"
    end
  end

  def install
    bin.install Dir["*"][0] => "buckle"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/buckle --version 2>&1 || true")
  end
end
