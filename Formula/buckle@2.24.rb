class BuckleAT224 < Formula
  desc "Lightweight bootstrapping of servers, with amazing observability and"
  homepage "http://buckle.sierrasoftworks.com/"
  version "2.24.0"
  license "MIT"
  keg_only :versioned_formula

  on_macos do
    on_arm do
      # tap:darwin-arm64
      url "https://github.com/SierraSoftworks/buckle/releases/download/v2.24.0/buckle-darwin-arm64"
      sha256 "b3e392fd7b132c60f14794fb9f52c11b62e7002f8cd7da29ab208ed81b765538"
    end
    on_intel do
      # tap:darwin-amd64
      url "https://github.com/SierraSoftworks/buckle/releases/download/v2.24.0/buckle-darwin-amd64"
      sha256 "ce12f7f3db2de5d02ad1ee4ebdeb3b8b445c3bfed81434789a5ca91450984756"
    end
  end

  on_linux do
    on_arm do
      # tap:linux-arm64
      url "https://github.com/SierraSoftworks/buckle/releases/download/v2.24.0/buckle-linux-arm64"
      sha256 "c0c17f5336c80688eb525642b43b8032d23fde565b18fa8766e5fd194c361ad2"
    end
    on_intel do
      # tap:linux-amd64
      url "https://github.com/SierraSoftworks/buckle/releases/download/v2.24.0/buckle-linux-amd64"
      sha256 "2df927750949492d487e8c20b37c1bfdf3cc24ce82e5d8abc8b1228d462edef9"
    end
  end

  def install
    bin.install Dir["*"][0] => "buckle"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/buckle --version 2>&1 || true")
  end
end
