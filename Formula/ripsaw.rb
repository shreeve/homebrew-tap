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
      url "https://github.com/shreeve/ripsaw/releases/download/v0.5.15/ripsaw-v0.5.15-osx-arm64.tar.gz"
      sha256 "736ca87a37f9281f6abee341a0fed6e57916a5a35aea1df67998c1a0ca759a38"
    end
    on_intel do
      url "https://github.com/shreeve/ripsaw/releases/download/v0.5.15/ripsaw-v0.5.15-osx-amd64.tar.gz"
      sha256 "115ff8102bb7cf4b7892dbefce5f973c479f948e672dc56b3f9971f2e0e51ffc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/shreeve/ripsaw/releases/download/v0.5.15/ripsaw-v0.5.15-linux-arm64.tar.gz"
      sha256 "7190ca555dddcbcade95723c5a81deda2a31a11c42502eb3bf1de3e1bfd91aa2"
    end
    on_intel do
      url "https://github.com/shreeve/ripsaw/releases/download/v0.5.15/ripsaw-v0.5.15-linux-amd64.tar.gz"
      sha256 "ccba01b0270e8a4571085432b83f7492f3242a651c49df7656344e516a8be95c"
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
