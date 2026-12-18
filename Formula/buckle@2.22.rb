class BuckleAT222 < Formula
  desc "Lightweight bootstrapping of servers, with amazing observability and"
  homepage "http://buckle.sierrasoftworks.com/"
  version "2.22.3"
  license "MIT"
  keg_only :versioned_formula

  on_macos do
    on_arm do
      # tap:darwin-arm64
      url "https://github.com/SierraSoftworks/buckle/releases/download/v2.22.3/buckle-darwin-arm64"
      sha256 "4768dfd198e34d03892bb3638e478208490c026d9e5e0ceade44de84c8ad28b2"
    end
    on_intel do
      # tap:darwin-amd64
      url "https://github.com/SierraSoftworks/buckle/releases/download/v2.22.3/buckle-darwin-amd64"
      sha256 "9c228fd3d9a76aeb306ab58da8a681c03ba0f4b5242e56767cbde49f35793e78"
    end
  end

  on_linux do
    on_arm do
      # tap:linux-arm64
      url "https://github.com/SierraSoftworks/buckle/releases/download/v2.22.3/buckle-linux-arm64"
      sha256 "04f2afe13d3e8e488e6cecda936b176618cff5514c8488a125c92c5153f9bd94"
    end
    on_intel do
      # tap:linux-amd64
      url "https://github.com/SierraSoftworks/buckle/releases/download/v2.22.3/buckle-linux-amd64"
      sha256 "938753c3a67bf23c996553f22db3ff190c6e82b745f68b2a487ea8a350b224d2"
    end
  end

  def install
    bin.install Dir["*"][0] => "buckle"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/buckle --version 2>&1 || true")
  end
end
