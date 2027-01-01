class BuckleAT225 < Formula
  desc "Lightweight bootstrapping of servers, with amazing observability and"
  homepage "http://buckle.sierrasoftworks.com/"
  version "2.25.0"
  license "MIT"
  keg_only :versioned_formula

  on_macos do
    on_arm do
      # tap:darwin-arm64
      url "https://github.com/SierraSoftworks/buckle/releases/download/v2.25.0/buckle-darwin-arm64"
      sha256 "bb951982cfb62245554e97fb7a9519fb16eb449058f3b56274de6b110256f2f8"
    end
    on_intel do
      # tap:darwin-amd64
      url "https://github.com/SierraSoftworks/buckle/releases/download/v2.25.0/buckle-darwin-amd64"
      sha256 "bf715cc60f8ae392e0d216554613a7f8fab145e1b292560516fbabe90f8b7329"
    end
  end

  on_linux do
    on_arm do
      # tap:linux-arm64
      url "https://github.com/SierraSoftworks/buckle/releases/download/v2.25.0/buckle-linux-arm64"
      sha256 "f23d80c0a453be40adaea27cbedd4e206dd80dd83d7d053ef78a80d44b624f78"
    end
    on_intel do
      # tap:linux-amd64
      url "https://github.com/SierraSoftworks/buckle/releases/download/v2.25.0/buckle-linux-amd64"
      sha256 "efefcdbe2e169bfad62625ad71409ecd22717d1d3692c6741ab251b2b65e7147"
    end
  end

  def install
    bin.install Dir["*"][0] => "buckle"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/buckle --version 2>&1 || true")
  end
end
