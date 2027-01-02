class BuckleAT30 < Formula
  desc "Lightweight bootstrapping of servers, with amazing observability and"
  homepage "http://buckle.sierrasoftworks.com/"
  version "3.0.0"
  license "MIT"
  keg_only :versioned_formula

  on_macos do
    on_arm do
      # tap:darwin-arm64
      url "https://github.com/SierraSoftworks/buckle/releases/download/v3.0.0/buckle-darwin-arm64"
      sha256 "a3f5a45c74e07eafb703251e5403385175abcdb48e90dbb3b374fa3618a5b1bc"
    end
    on_intel do
      # tap:darwin-amd64
      url "https://github.com/SierraSoftworks/buckle/releases/download/v3.0.0/buckle-darwin-amd64"
      sha256 "c16a3cb4e79d2d310550e24a4c65527aa11756ad736e77b4bbb14e2e3bae466f"
    end
  end

  on_linux do
    on_arm do
      # tap:linux-arm64
      url "https://github.com/SierraSoftworks/buckle/releases/download/v3.0.0/buckle-linux-arm64"
      sha256 "a61f4b9fe1068b0396e42b7a0ad6df7004754a8b0743a5ccb15b1207c97ee4b6"
    end
    on_intel do
      # tap:linux-amd64
      url "https://github.com/SierraSoftworks/buckle/releases/download/v3.0.0/buckle-linux-amd64"
      sha256 "ebf9f63fcdeb44de33b7664ad937529025dc0bd5ec35e04d54a5cf60256b3263"
    end
  end

  def install
    bin.install Dir["*"][0] => "buckle"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/buckle --version 2>&1 || true")
  end
end
