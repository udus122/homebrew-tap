class Edgeload < Formula
  desc "Load testing from your computer or distributed over several regions"
  homepage "https://edgeload.udus.dev"
  version "0.13.0"
  license "MIT"

  bottle do
    root_url "https://github.com/udus122/edgeload/releases/download/v0.13.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "ad9d162c9ef390cb40458cf0f3ec9753897e675785c3986ffcbb4b768484df46"
    sha256 cellar: :any_skip_relocation, sonoma: "4c4030dfa1dd759115580bd012ebc928e80e62e06941b41120e35552a3d98f46"
    sha256 cellar: :any_skip_relocation, arm64_linux: "88a2fb0a76dfcf6a8596dce207b0d42542729f08e016f78bd2b391988a5c18c0"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "dd8ff4d60d082a184cacaadfcc934af47239bb273a702e1a23a9cfbd911443d5"
  end

  on_macos do
    on_arm do
      url "https://github.com/udus122/edgeload/releases/download/v0.13.0/edgeload-darwin-arm64.tar.gz"
      sha256 "7f08636fdb5ecde519fa3be8d7f6b4ec12c10d7880d95dc8203fd3fe4ad2f45c"
    end
    on_intel do
      url "https://github.com/udus122/edgeload/releases/download/v0.13.0/edgeload-darwin-x64.tar.gz"
      sha256 "c670b7615f9c4adbd86f5ebfd2c961ae0346c09e5e12e6ce0fadbe09e85c7a2f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udus122/edgeload/releases/download/v0.13.0/edgeload-linux-arm64.tar.gz"
      sha256 "ad830f7838988f9938577220712d3bf0bc9450f4c53aaf0f0bdda1554de85821"
    end
    on_intel do
      url "https://github.com/udus122/edgeload/releases/download/v0.13.0/edgeload-linux-x64.tar.gz"
      sha256 "db7f1e5856a8538be1540b8b4edbfa6167c6a3b1c33b59d6d62a0ecb0af6c766"
    end
  end

  def install
    bin.install "edgeload"
    bin.install_symlink "edgeload" => "eload"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/edgeload --version")
  end
end
