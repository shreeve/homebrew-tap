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
      url "https://github.com/shreeve/ripsaw/releases/download/v0.5.12/ripsaw-v0.5.12-osx-arm64.tar.gz"
      sha256 "006fdc6b650e356df10ed198808470bc6c2f90c3a1ba9f3e833b87cf83855c4a"
    end
    on_intel do
      url "https://github.com/shreeve/ripsaw/releases/download/v0.5.12/ripsaw-v0.5.12-osx-amd64.tar.gz"
      sha256 "4803d763edc5284c14972563310f9bc90ecc4f19df5fc3cbbbccae9b3dd8b406"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/shreeve/ripsaw/releases/download/v0.5.12/ripsaw-v0.5.12-linux-arm64.tar.gz"
      sha256 "dbf7dcc29fd60c1b7523f407bcbca05c90e2b2a80756ddc7a8da10ffd7f1436f"
    end
    on_intel do
      url "https://github.com/shreeve/ripsaw/releases/download/v0.5.12/ripsaw-v0.5.12-linux-amd64.tar.gz"
      sha256 "5fcc2e102f5aa6b10ba79b717b48c73dd7978f42e7f9e9187a7880b3012bdbb8"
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
      On a Mac, `brew install --cask shreeve/tap/ripsaw-app` brings the app and this command
      together. Use one or the other.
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
