class Edgeload < Formula
  desc "Load testing from your computer or distributed over several regions"
  homepage "https://edgeload.udus.dev"
  version "0.10.3"
  license "MIT"

  bottle do
    root_url "https://github.com/udus122/edgeload/releases/download/v0.10.3"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "8f6f3765d70cd4ba7e458d6858630dcf8e7455ab0aa445f8ca01fe6756fc38bd"
    sha256 cellar: :any_skip_relocation, sonoma: "4cb05a4b443921a6336ba7cb0c12083c137bb31904cd497f7ecbf5a4866ada75"
    sha256 cellar: :any_skip_relocation, arm64_linux: "2241d5fabfa3b2a4bcd59db2408bf0e0b07333f839ba9ab34681f3f01e173eae"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "6aa85abb6a4027c777d0943f2725f0bfe5a6adddef8accd0b75d60d8d22edc95"
  end

  on_macos do
    on_arm do
      url "https://github.com/udus122/edgeload/releases/download/v0.10.3/edgeload-darwin-arm64.tar.gz"
      sha256 "b078586ede71c2427e058515f238f8a1596ade22bb4662352bbfd378ca03b46b"
    end
    on_intel do
      url "https://github.com/udus122/edgeload/releases/download/v0.10.3/edgeload-darwin-x64.tar.gz"
      sha256 "50880bfa157c89f0710a5f2a1a16c7c8210829ccc3cf04607e5dfcb2c5cf67e7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udus122/edgeload/releases/download/v0.10.3/edgeload-linux-arm64.tar.gz"
      sha256 "9036885cd244089ac4b319dc45540c6f7e5162c010114077cf2a0c8a019916da"
    end
    on_intel do
      url "https://github.com/udus122/edgeload/releases/download/v0.10.3/edgeload-linux-x64.tar.gz"
      sha256 "502b8ff60fe9bc4c4b07ee9f54d7f46ce10ee25318afc1a7bff0a8a4b3b15c63"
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
