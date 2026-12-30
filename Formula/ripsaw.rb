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
      url "https://github.com/shreeve/ripsaw/releases/download/v0.5.8/ripsaw-v0.5.8-osx-arm64.tar.gz"
      sha256 "1e7dddb98cc6736dbacd2d05804877a5b6e3701896fe040aaec8cc34d808ea31"
    end
    on_intel do
      url "https://github.com/shreeve/ripsaw/releases/download/v0.5.8/ripsaw-v0.5.8-osx-amd64.tar.gz"
      sha256 "795ce60c2ebfb9467ec1172e3196ae272bece8f8f33c5604203ea1a7466e5210"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/shreeve/ripsaw/releases/download/v0.5.8/ripsaw-v0.5.8-linux-arm64.tar.gz"
      sha256 "d36715b1707bea08b111e38cc8155f9e70f3dc751ce57b393f39d90da10d4413"
    end
    on_intel do
      url "https://github.com/shreeve/ripsaw/releases/download/v0.5.8/ripsaw-v0.5.8-linux-amd64.tar.gz"
      sha256 "41872ff771b6dc3fc5e27260afbc3291a174f1ecc8569473635b3e04e9812d24"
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
