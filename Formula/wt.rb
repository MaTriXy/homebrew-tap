class Wt < Formula
  desc "Git worktrees for coding agents that cost little disk"
  homepage "https://matrixy.github.io/wt/"
  version "0.2.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/MaTriXy/wt/releases/download/v#{version}/wt-darwin-arm64.tar.gz"
      sha256 "4a74a23a08d72aca256ca23e7a85d56b6c460f78acb0e3c16847c579b41c6fc7"
    else
      url "https://github.com/MaTriXy/wt/releases/download/v#{version}/wt-darwin-amd64.tar.gz"
      sha256 "265a5ff5a5f54988b6292d7a0d8e237e915eff992f329b14f0ebed847e490617"
    end
  end

  # Static binaries: any distribution. The sha256 lines stay in this order,
  # darwin-arm64, darwin-amd64, linux-amd64, linux-arm64, for update-formula.
  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/MaTriXy/wt/releases/download/v#{version}/wt-linux-amd64.tar.gz"
      sha256 "7408de45b93a3422e8382253fef87c36f8c4e2aeb886e5427d8c5c752b88c83f"
    else
      url "https://github.com/MaTriXy/wt/releases/download/v#{version}/wt-linux-arm64.tar.gz"
      sha256 "8a91d2467ae6f0ff09fdf38e7e47c5b44242c44ed255bd47a13d3e4ff3f877ab"
    end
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
