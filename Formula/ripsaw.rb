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
      url "https://github.com/shreeve/ripsaw/releases/download/v0.5.14/ripsaw-v0.5.14-osx-arm64.tar.gz"
      sha256 "6a6a1ec5e0e8bdfe5e6489fcfc213992846755929f995a9f7468118dc777cd78"
    end
    on_intel do
      url "https://github.com/shreeve/ripsaw/releases/download/v0.5.14/ripsaw-v0.5.14-osx-amd64.tar.gz"
      sha256 "c6bf5b3ebc89ea60ad750660b72bd9f40985b0a52cf44d63abaf0afcac90a846"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/shreeve/ripsaw/releases/download/v0.5.14/ripsaw-v0.5.14-linux-arm64.tar.gz"
      sha256 "b81b9c30d8bdc96c5b1c95792ca9998164250393d18506402a22ea34194b60ad"
    end
    on_intel do
      url "https://github.com/shreeve/ripsaw/releases/download/v0.5.14/ripsaw-v0.5.14-linux-amd64.tar.gz"
      sha256 "a3625f4c6c017bd7c04d0c2cd908ef118f6c5eb620c9a00aff9f221b5fe891bb"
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
