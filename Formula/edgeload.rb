class Edgeload < Formula
  desc "Load testing from your computer or distributed over several regions"
  homepage "https://edgeload.udus.dev"
  version "0.12.0"
  license "MIT"

  bottle do
    root_url "https://github.com/udus122/edgeload/releases/download/v0.12.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "883bd0fa6de8e81db94c3995d384d57215a1e8e83102edf2f44cc3a1fddcb032"
    sha256 cellar: :any_skip_relocation, sonoma: "aa3e2cc341edc40ffbd5131eac6060ad5dce6bf9c93649991a0bf0dfac0a603e"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0f5224d76685d5143dd90651c03f50cfe9b20b6ace87c90d2dcb3b0c6e239f4f"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "2ce533f0df6f4a52da9182b7c10579925c874b52d01ee02be174daa08178fbad"
  end

  on_macos do
    on_arm do
      url "https://github.com/udus122/edgeload/releases/download/v0.12.0/edgeload-darwin-arm64.tar.gz"
      sha256 "f78f6e65573c87d1944920bba24d7d0aab79352b53591ef384c55b866a6ab353"
    end
    on_intel do
      url "https://github.com/udus122/edgeload/releases/download/v0.12.0/edgeload-darwin-x64.tar.gz"
      sha256 "fdf25c949cd05303c5bfc748078741cbd904e9bd08b66031ef66f3118b39f6ee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udus122/edgeload/releases/download/v0.12.0/edgeload-linux-arm64.tar.gz"
      sha256 "72e041428bb7b352d5fb9cdd2b42fff3214b32ee16a596bb387e41f108957da2"
    end
    on_intel do
      url "https://github.com/udus122/edgeload/releases/download/v0.12.0/edgeload-linux-x64.tar.gz"
      sha256 "f9bd1761b96e4e4a4da9936d6cea159066dfd2fcda6aab4b3ed7930491d0f30a"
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
