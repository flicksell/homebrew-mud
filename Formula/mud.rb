class Mud < Formula
  desc "Build and package tool for C and C++ that runs CMake"
  homepage "https://github.com/flicksell/mudskipper"
  url "https://github.com/flicksell/mudskipper/releases/download/v0.1.1/mud-universal-apple-darwin.tar.gz"
  sha256 "c2d3a0802fa3912ea5cd5e1fdec09d62ff3749bc6a0badf55c3c391fed7302db"
  license "MIT"

  # The archive above is that of macOS, for Apple Silicon and Intel.
  on_linux do
    on_intel do
      url "https://github.com/flicksell/mudskipper/releases/download/v0.1.1/mud-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e133646b87b51ffb804f41bf0f8f179f453e09de5dd370ea2768c48e24a68f5c"
    end
    on_arm do
      url "https://github.com/flicksell/mudskipper/releases/download/v0.1.1/mud-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a638a6c96e76760fb8c518a294fe8a39da2cf7dff415c136e2282da6e71b0e65"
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
