class RustakAT01 < Formula
  desc "Single-binary TAK server for ATAK and CloudTAK, secure by default"
  homepage "https://github.com/SierraSoftworks/rustak"
  version "0.1.7"
  license "MIT"
  keg_only :versioned_formula

  on_linux do
    on_arm do
      # tap:linux-arm64
      url "https://github.com/SierraSoftworks/rustak/releases/download/v0.1.7/rustak-linux-arm64"
      sha256 "30dc46c3be3ec227e14f652e33440c17a73d6fa47e9d42af2a9350f1b5848d07"
    end
    on_intel do
      # tap:linux-amd64
      url "https://github.com/SierraSoftworks/rustak/releases/download/v0.1.7/rustak-linux-amd64"
      sha256 "8d2e78f3867b14617033ab3e45520c92265b8bb0d84a6b694ea5722a6ec97cc6"
    end
  end

  def install
    bin.install Dir["*"][0] => "rustak"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustak --version 2>&1 || true")
  end
end
