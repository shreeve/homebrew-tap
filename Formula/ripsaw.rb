class Ripsaw < Formula
  desc "Shared CPU budget for builds, tests and AI coding agents"
  homepage "https://github.com/shreeve/ripsaw"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/shreeve/ripsaw/releases/download/v0.5.10/ripsaw-v0.5.10-osx-arm64.tar.gz"
      sha256 "2a612b59db4957797556f785d5becbbe7b9b809774c0b4cac2c3e62738e4e9d5"
    end
    on_intel do
      url "https://github.com/shreeve/ripsaw/releases/download/v0.5.10/ripsaw-v0.5.10-osx-amd64.tar.gz"
      sha256 "8680577496cace98a7cd89aaf186893f043bc1b683df623df24a49faac6736cb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/shreeve/ripsaw/releases/download/v0.5.10/ripsaw-v0.5.10-linux-arm64.tar.gz"
      sha256 "560ca36eb29636704608c61bb7d140c029919f6155a3a86148a845477ec08bec"
    end
    on_intel do
      url "https://github.com/shreeve/ripsaw/releases/download/v0.5.10/ripsaw-v0.5.10-linux-amd64.tar.gz"
      sha256 "403f327ec031de17a0940b3249eb27db492dd39f4b67574386d38649d8ef113f"
    end
  end

  def install
    bin.install "ripsaw"
    doc.install Dir["*.md"], "LICENSE"
    pkgshare.install "contrib"
  end

  def caveats
    <<~EOS
      Update with `brew upgrade ripsaw`, not `ripsaw update`, so Homebrew keeps track of the file.
      A running pool keeps its release until it exits, normally after an idle minute.
      The Mac dashboard is not part of this formula.
      A Linux user service unit is in #{opt_pkgshare}/contrib/systemd.
    EOS
  end

  test do
    home = testpath/"pool"
    home.mkpath
    home.chmod 0700
    output = shell_output("RIPSAW_HOME=#{home} #{bin}/ripsaw version")
    assert_match "Pool   not running", output
    assert_match "Release v#{version}", output
  end
end
