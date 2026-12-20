class BuckleAT224 < Formula
  desc "Lightweight bootstrapping of servers, with amazing observability and"
  homepage "http://buckle.sierrasoftworks.com/"
  version "2.24.1"
  license "MIT"
  keg_only :versioned_formula

  on_macos do
    on_arm do
      # tap:darwin-arm64
      url "https://github.com/SierraSoftworks/buckle/releases/download/v2.24.1/buckle-darwin-arm64"
      sha256 "3ffd14261304d71da5fb9869f69bf665fe74bb1e60d3e68d62c579225a2ffbdf"
    end
    on_intel do
      # tap:darwin-amd64
      url "https://github.com/SierraSoftworks/buckle/releases/download/v2.24.1/buckle-darwin-amd64"
      sha256 "be2e43b16fab4135f28550eba4768ac587be8974c527156b2f13e8af285f1624"
    end
  end

  on_linux do
    on_arm do
      # tap:linux-arm64
      url "https://github.com/SierraSoftworks/buckle/releases/download/v2.24.1/buckle-linux-arm64"
      sha256 "b3d1bb84f8679f3fe2be4df588daca96cd56961163eacdfe8402124a5a09a317"
    end
    on_intel do
      # tap:linux-amd64
      url "https://github.com/SierraSoftworks/buckle/releases/download/v2.24.1/buckle-linux-amd64"
      sha256 "7d1742071472bafc767a850088c53500ea125203addc7d3849b9097e681733e5"
    end
  end

  def install
    bin.install Dir["*"][0] => "buckle"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/buckle --version 2>&1 || true")
  end
end
