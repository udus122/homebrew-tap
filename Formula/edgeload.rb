class Edgeload < Formula
  desc "Load testing from your computer or distributed over several regions"
  homepage "https://edgeload.udus.dev"
  version "0.8.1"
  license "MIT"

  bottle do
    root_url "https://github.com/udus122/edgeload/releases/download/v0.8.1"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "191294d7773914972f253cb3ee6d8e33afa3fc9e2f7f182aa02108546bce1278"
    sha256 cellar: :any_skip_relocation, sonoma: "9a9e641604dcf621b967a0333d528e1a98a74d91ce4516e4b6a34abb464b03e7"
    sha256 cellar: :any_skip_relocation, arm64_linux: "090ec86c766139e2ac945f888882660854bdaaf76cce61724d377ce5aecdc6a5"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "97d339a192aa01341be519ddcf0197cd2a93ac53cfe9edb3717b0ac934b6f3fa"
  end

  on_macos do
    on_arm do
      url "https://github.com/udus122/edgeload/releases/download/v0.8.1/edgeload-darwin-arm64.tar.gz"
      sha256 "3f2315737f04ab02ea3f87b0015b382eff2e5d53c9583f98b8d11edf4cc9696b"
    end
    on_intel do
      url "https://github.com/udus122/edgeload/releases/download/v0.8.1/edgeload-darwin-x64.tar.gz"
      sha256 "167e66d718498e96dec9770c145c169df38d1b2eb4dd7911232f26f2a09f2c95"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udus122/edgeload/releases/download/v0.8.1/edgeload-linux-arm64.tar.gz"
      sha256 "cdb9d6917a07522b46d3d44d55b9e16ab6e2647e57bc0138368d12cf573c127a"
    end
    on_intel do
      url "https://github.com/udus122/edgeload/releases/download/v0.8.1/edgeload-linux-x64.tar.gz"
      sha256 "990f36323869436edcfed0eb419e4a02b40b693436480f05aaed5ef7c40f9cab"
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
