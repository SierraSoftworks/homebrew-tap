class GitToolAT40 < Formula
  desc "Stop worrying about where your code is saved and start being more productive"
  homepage "https://git-tool.sierrasoftworks.com"
  version "4.0.1"
  license "MIT"
  keg_only :versioned_formula

  on_macos do
    on_arm do
      # tap:darwin-arm64
      url "https://github.com/SierraSoftworks/git-tool/releases/download/v4.0.1/git-tool-darwin-arm64"
      sha256 "9c73164e88e856ba336428d89d2c97170c6dd84b80296ffc70eb66d2cd316a78"
    end
    on_intel do
      # tap:darwin-amd64
      url "https://github.com/SierraSoftworks/git-tool/releases/download/v4.0.1/git-tool-darwin-amd64"
      sha256 "74e7a612645c4335d9da6c47bca5c48ded244c3a23072746b191238fdb0e138d"
    end
  end

  on_linux do
    on_arm do
      # tap:linux-arm64
      url "https://github.com/SierraSoftworks/git-tool/releases/download/v4.0.1/git-tool-linux-arm64"
      sha256 "7f7b30aa618ed9b0ea8ee881e2f2e8f0f388d5d052f65b94394954ddfa853b0e"
    end
    on_intel do
      # tap:linux-amd64
      url "https://github.com/SierraSoftworks/git-tool/releases/download/v4.0.1/git-tool-linux-amd64"
      sha256 "4b9f607f6f289087a83285c95a435c1eb964bd0e83f388e97e55a5cc33d8457c"
    end
  end

  def install
    bin.install Dir["*"][0] => "git-tool"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/git-tool --version 2>&1 || true")
  end
end
