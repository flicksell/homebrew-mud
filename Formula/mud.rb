class Mud < Formula
  desc "Build and package tool for C and C++ that runs CMake"
  homepage "https://github.com/flicksell/mudskipper"
  url "https://github.com/flicksell/mudskipper/releases/download/v0.1.0/mud-universal-apple-darwin.tar.gz"
  sha256 "c94ab2a50f13ab91f34977f0d94aeb7e02d86dad34bc0bd454309f1dece44186"
  license "MIT"

  # The archive above is that of macOS, for Apple Silicon and Intel.
  on_linux do
    on_intel do
      url "https://github.com/flicksell/mudskipper/releases/download/v0.1.0/mud-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bc082a1acb84e7ce4d23f45a92ecb075aabffb3c63f62be0eabdc256e5d91813"
    end
    on_arm do
      url "https://github.com/flicksell/mudskipper/releases/download/v0.1.0/mud-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f2b92eb40451485b2fb4674dc0a81c9c13a377f0439c6afe817defd65aaf00c0"
    end
  end

  def install
    bin.install "mud"
    prefix.install "THIRD-PARTY-LICENSES"
  end

  test do
    assert_match "mud #{version} ", shell_output("#{bin}/mud --version")
  end
end
