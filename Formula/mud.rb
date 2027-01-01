class Mud < Formula
  desc "Build and package tool for C and C++ that runs CMake"
  homepage "https://github.com/flicksell/mudskipper"
  url "https://github.com/flicksell/mudskipper/releases/download/v0.1.2/mud-universal-apple-darwin.tar.gz"
  sha256 "c4e4e73e6128be9873245792042f02c66a8f9153e3032de94476deaca490875c"
  license "MIT"

  # The archive above is that of macOS, for Apple Silicon and Intel.
  on_linux do
    on_intel do
      url "https://github.com/flicksell/mudskipper/releases/download/v0.1.2/mud-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7857141cc78bf9a1c38f90777d32b4ce3716f17bfd65925dad534b4c82d38968"
    end
    on_arm do
      url "https://github.com/flicksell/mudskipper/releases/download/v0.1.2/mud-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7c8e8a16215d525d75d10285e0aad1973b04b2e3533ae27d788703be21464900"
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
