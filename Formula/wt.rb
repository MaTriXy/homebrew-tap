class Wt < Formula
  desc "Git worktrees for coding agents that cost little disk"
  homepage "https://matrixy.github.io/wt/"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/MaTriXy/wt/releases/download/v#{version}/wt-darwin-arm64.tar.gz"
      sha256 "3239b786091caba2928b94f01030173752f212961b9d902b3cba9104d8b3586e"
    else
      url "https://github.com/MaTriXy/wt/releases/download/v#{version}/wt-darwin-amd64.tar.gz"
      sha256 "a7e169a3c4b6f8963aca86b003658a0eca99dfedbf212c31e11b102bf851c533"
    end
  end

  on_linux do
    url "https://github.com/MaTriXy/wt/releases/download/v#{version}/wt-linux-amd64.tar.gz"
    sha256 "2853c18cbcac36215e9d4d0a7d6b7d113914855acc34ddaa6891ef18917e56bd"
  end

  def install
    # The package keeps its own layout: bin/wt finds libexec/, pins.env and
    # tools/bin (git-coworktree, cargo-gc) next to it.
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/wt"
  end

  def caveats
    <<~EOS
      Set up a repository with:
        wt init && wt init --write
      Copy-on-write needs APFS, btrfs or XFS; elsewhere worktrees are full copies.
    EOS
  end

  test do
    assert_match "wt #{version}", shell_output("#{bin}/wt version")
    system "git", "init", "-q", testpath/"repo"
    cd testpath/"repo" do
      doctor = shell_output("#{bin}/wt doctor")
      assert_match "tools/bin/git-coworktree", doctor
      assert_match "tools/bin/cargo-gc", doctor
    end
  end
end
