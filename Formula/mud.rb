class Mud < Formula
  desc "Build and package tool for C and C++ that runs CMake"
  homepage "https://github.com/flicksell/mudskipper"
  version "0.0.0"
  license "MIT"

  on_macos do
    url "https://github.com/flicksell/mudskipper/releases/download/v0.0.0/mud-universal-apple-darwin.tar.gz"
    sha256 "0000000000000000000000000000000000000000000000000000000000000000"
  end

  on_linux do
    on_intel do
      url "https://github.com/flicksell/mudskipper/releases/download/v0.0.0/mud-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
    on_arm do
      url "https://github.com/flicksell/mudskipper/releases/download/v0.0.0/mud-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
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
