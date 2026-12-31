class GithubBackupAT34 < Formula
  desc "Automatically backup your GitHub repositories"
  homepage "https://github-backup.sierrasoftworks.com/"
  version "3.4.15"
  license "MIT"
  keg_only :versioned_formula

  on_macos do
    on_arm do
      # tap:darwin-arm64
      url "https://github.com/SierraSoftworks/github-backup/releases/download/v3.4.15/github-backup-darwin-arm64"
      sha256 "0e9e655225cb58cee69e373f1bc6b440ce2584f83045bba34c3049a87f3d0436"
    end
    on_intel do
      # tap:darwin-amd64
      url "https://github.com/SierraSoftworks/github-backup/releases/download/v3.4.15/github-backup-darwin-amd64"
      sha256 "c7b04361443836eaf9a7e60e2f4b66bba9b817aa2a0d1f66da20cab222fd6902"
    end
  end

  on_linux do
    on_arm do
      # tap:linux-arm64
      url "https://github.com/SierraSoftworks/github-backup/releases/download/v3.4.15/github-backup-linux-arm64"
      sha256 "04675340fd3162fb92faa7abd0b57becd7a02a2ebbca0ea3fa02469516410e2a"
    end
    on_intel do
      # tap:linux-amd64
      url "https://github.com/SierraSoftworks/github-backup/releases/download/v3.4.15/github-backup-linux-amd64"
      sha256 "b4ab517d1fc8642ec20a6d965fe6e45051a6b2986d7961e5a9abc1b1272b0f6c"
    end
  end

  def install
    bin.install Dir["*"][0] => "github-backup"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/github-backup --version 2>&1 || true")
  end
end
