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
      url "https://github.com/shreeve/ripsaw/releases/download/v0.5.11/ripsaw-v0.5.11-osx-arm64.tar.gz"
      sha256 "9c06357266d518337b73b03dd0775919405c1cf8229509414a3fa0328b95ff52"
    end
    on_intel do
      url "https://github.com/shreeve/ripsaw/releases/download/v0.5.11/ripsaw-v0.5.11-osx-amd64.tar.gz"
      sha256 "a029782da48cba9b8d49a9fd6fc8ff447ec6c0c23c158594939c7ec13a3ace62"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/shreeve/ripsaw/releases/download/v0.5.11/ripsaw-v0.5.11-linux-arm64.tar.gz"
      sha256 "4e418d49be546e6536c57b6672dfcb77675e6dedb1381d9572584ed02a007ee5"
    end
    on_intel do
      url "https://github.com/shreeve/ripsaw/releases/download/v0.5.11/ripsaw-v0.5.11-linux-amd64.tar.gz"
      sha256 "7c5c0e27869ef6d34d256ea5409b5b341cee843d46920b8cd07eb09cf24aad80"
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
