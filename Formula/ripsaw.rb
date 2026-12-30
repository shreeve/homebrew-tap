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
      url "https://github.com/shreeve/ripsaw/releases/download/v0.5.13/ripsaw-v0.5.13-osx-arm64.tar.gz"
      sha256 "0ba1e5b870d9458b8f5d245e99c69f61d25abaff8849b865fb0f47cc2dc55a05"
    end
    on_intel do
      url "https://github.com/shreeve/ripsaw/releases/download/v0.5.13/ripsaw-v0.5.13-osx-amd64.tar.gz"
      sha256 "81ad3f5c9b27aa9ea4295296f7c92de4fe01f414bdc94b1d603ee7b9e0b843d3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/shreeve/ripsaw/releases/download/v0.5.13/ripsaw-v0.5.13-linux-arm64.tar.gz"
      sha256 "bf48890b4f229616d89c10603a8b34b0fe49d27e90f1c9c8cd07f05faa5a88e7"
    end
    on_intel do
      url "https://github.com/shreeve/ripsaw/releases/download/v0.5.13/ripsaw-v0.5.13-linux-amd64.tar.gz"
      sha256 "6567ca8d05c74f1539c5868b93fba06375689aeea817e825bce89d0d872f3f70"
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
