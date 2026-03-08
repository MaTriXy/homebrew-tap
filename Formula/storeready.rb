class Storeready < Formula
  desc "Pre-submission checkup for mobile apps on Apple App Store and Google Play"
  homepage "https://github.com/MaTriXy/StoreReady"
  version "0.1.0"
  license "MPL-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/MaTriXy/StoreReady/releases/download/v#{version}/storeready-darwin-arm64.tar.gz"
      sha256 "25d57716af166174c5f2d6d03a1480b12e5fe464bfa7b38373476fb738b9ce68"
    else
      url "https://github.com/MaTriXy/StoreReady/releases/download/v#{version}/storeready-darwin-amd64.tar.gz"
      sha256 "4b6d42aab44e6c916dfb8de2aac929e2dbbc36c8cd28b2e2ff404e900502ce1a"
    end
  end

  on_linux do
    url "https://github.com/MaTriXy/StoreReady/releases/download/v#{version}/storeready-linux-amd64.tar.gz"
    sha256 "630a03742039e9c9b84266236b8d22ce49db09d611c981673f2e0290af040713"
  end

  def install
    bin.install "storeready"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/storeready --version")
  end
end
