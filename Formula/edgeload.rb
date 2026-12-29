class Edgeload < Formula
  desc "Load testing from your computer or distributed over several regions"
  homepage "https://edgeload.udus.dev"
  version "0.10.1"
  license "MIT"

  bottle do
    root_url "https://github.com/udus122/edgeload/releases/download/v0.10.1"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "78e0948e55478e61ed01756cb7b44dc3df530f016c20df72ab4b4ec4abaaee3f"
    sha256 cellar: :any_skip_relocation, sonoma: "6e740840197398079d9857971601f729a84544c4d5c5b3ff8e5d964fc1b1aa13"
    sha256 cellar: :any_skip_relocation, arm64_linux: "a06f0aca61c5c1770c79bf75dcdf56aa804673011b6eb1ddf250a874487e7783"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "674970bacdf4fbe156e9ebd70cdfd5bcede5ef0179bb7d507464c3aedf71fcab"
  end

  on_macos do
    on_arm do
      url "https://github.com/udus122/edgeload/releases/download/v0.10.1/edgeload-darwin-arm64.tar.gz"
      sha256 "8e68993248b819f24cf364ddf79bd93dc7accdb40de1cb06ca3ff509a7b73230"
    end
    on_intel do
      url "https://github.com/udus122/edgeload/releases/download/v0.10.1/edgeload-darwin-x64.tar.gz"
      sha256 "f72b3b4ff24dc52918b5ad44ca2c2653169cac03dab6f352e41ff2c1a784fa88"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udus122/edgeload/releases/download/v0.10.1/edgeload-linux-arm64.tar.gz"
      sha256 "0663acde9d2f839a64331817a9037dd5fa76d80c1f8fb9599ea75d42f538cb3b"
    end
    on_intel do
      url "https://github.com/udus122/edgeload/releases/download/v0.10.1/edgeload-linux-x64.tar.gz"
      sha256 "c65f173cc54854a25bfa6bb86e87b7924526e7f660c850bfa782ed6dbee8ff6b"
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
