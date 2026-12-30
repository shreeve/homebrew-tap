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
      url "https://github.com/shreeve/ripsaw/releases/download/v0.5.9/ripsaw-v0.5.9-osx-arm64.tar.gz"
      sha256 "a229d04d259e761205b3513301d0b8be893cd59064be421ae18f8ae6f26d5cb1"
    end
    on_intel do
      url "https://github.com/shreeve/ripsaw/releases/download/v0.5.9/ripsaw-v0.5.9-osx-amd64.tar.gz"
      sha256 "5381750e8bfe6e0bdc5c06ffd9420ff21816969c4455a6680245a28536da0177"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/shreeve/ripsaw/releases/download/v0.5.9/ripsaw-v0.5.9-linux-arm64.tar.gz"
      sha256 "e36d9e5363ee46e697f34bb24bb433129b8a62ae6d54d624a6e9769b92df516e"
    end
    on_intel do
      url "https://github.com/shreeve/ripsaw/releases/download/v0.5.9/ripsaw-v0.5.9-linux-amd64.tar.gz"
      sha256 "8a84942cfd34293efa8882deb17821e52595740538d39cc2fbd9ad76c4e61409"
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
