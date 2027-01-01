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
      url "https://github.com/shreeve/ripsaw/releases/download/v0.5.17/ripsaw-v0.5.17-osx-arm64.tar.gz"
      sha256 "dbdbd5111e594e31d60fd4fdb1ffb1e0eb4cf367b978a0ef805800dc27a10fa8"
    end
    on_intel do
      url "https://github.com/shreeve/ripsaw/releases/download/v0.5.17/ripsaw-v0.5.17-osx-amd64.tar.gz"
      sha256 "ab612c0ee223e291120475f0de659c0a6e831d9ffdc2eeab727af4317e8bffe6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/shreeve/ripsaw/releases/download/v0.5.17/ripsaw-v0.5.17-linux-arm64.tar.gz"
      sha256 "a75d11cef2c766863a2a4c3ad8f66acacc51efb28c7ed00506650cbea0429738"
    end
    on_intel do
      url "https://github.com/shreeve/ripsaw/releases/download/v0.5.17/ripsaw-v0.5.17-linux-amd64.tar.gz"
      sha256 "dcdf01d9531e8d3413c511fbae52d189598cf5a99c22c506d924fc829af83ebc"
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
