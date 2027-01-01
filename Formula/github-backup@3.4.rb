class GithubBackupAT34 < Formula
  desc "Automatically backup your GitHub repositories"
  homepage "https://github-backup.sierrasoftworks.com/"
  version "3.4.16"
  license "MIT"
  keg_only :versioned_formula

  on_macos do
    on_arm do
      # tap:darwin-arm64
      url "https://github.com/SierraSoftworks/github-backup/releases/download/v3.4.16/github-backup-darwin-arm64"
      sha256 "dd43a2e10a609fe5eacbbc1191940ebe8ca165c7490fb630c6c2a87388152bc7"
    end
    on_intel do
      # tap:darwin-amd64
      url "https://github.com/SierraSoftworks/github-backup/releases/download/v3.4.16/github-backup-darwin-amd64"
      sha256 "ec2d4a75d384012e63cc8750f930735cdca1006da76e02302a9860af19f4beda"
    end
  end

  on_linux do
    on_arm do
      # tap:linux-arm64
      url "https://github.com/SierraSoftworks/github-backup/releases/download/v3.4.16/github-backup-linux-arm64"
      sha256 "5be097a370a0c9e80ab252dfa32af8e07bcf883403292b66235f91ac586dd35d"
    end
    on_intel do
      # tap:linux-amd64
      url "https://github.com/SierraSoftworks/github-backup/releases/download/v3.4.16/github-backup-linux-amd64"
      sha256 "fdeb8ef3466c0b38e46388908a252eff92280a3a63af02d5badc7751b5ad9d7c"
    end
  end

  def install
    bin.install Dir["*"][0] => "github-backup"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/github-backup --version 2>&1 || true")
  end
end
