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
      url "https://github.com/shreeve/ripsaw/releases/download/v0.5.16/ripsaw-v0.5.16-osx-arm64.tar.gz"
      sha256 "f60ba95beabb13fb7826def39a188be91ba2d951887f8e099707392e20bac57e"
    end
    on_intel do
      url "https://github.com/shreeve/ripsaw/releases/download/v0.5.16/ripsaw-v0.5.16-osx-amd64.tar.gz"
      sha256 "939511ffb0ab416ef88ed020227e5c28b5cc83caf69ef767218f25164a08897a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/shreeve/ripsaw/releases/download/v0.5.16/ripsaw-v0.5.16-linux-arm64.tar.gz"
      sha256 "792d0ea3e748507f5dfa832a32c88ddbe45c32b8299c197f35fc41540ba582c4"
    end
    on_intel do
      url "https://github.com/shreeve/ripsaw/releases/download/v0.5.16/ripsaw-v0.5.16-linux-amd64.tar.gz"
      sha256 "069e987d5a6ca2b398cc559b8c20fd8f677dda6477957698f93d08aaec14fe9b"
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
