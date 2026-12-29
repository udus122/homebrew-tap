class Edgeload < Formula
  desc "Load testing from your computer or distributed over several regions"
  homepage "https://edgeload.udus.dev"
  version "0.11.0"
  license "MIT"

  bottle do
    root_url "https://github.com/udus122/edgeload/releases/download/v0.11.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "8f962ef967ff74fc402b0783cfbdcc84ea4500eba620284c0588f9805c13da7f"
    sha256 cellar: :any_skip_relocation, sonoma: "4d0d6c91ee70791e956e4319a29463dbadf13958799424a4082f7eb14998fc50"
    sha256 cellar: :any_skip_relocation, arm64_linux: "1a1cf31edb1c30cbe69d4540413c900ffbe363896bef747c578a9d6c55e9c004"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "b9882780d50f6f2cc064065516bdc79ccc232094022d57fc7ac66262be15175c"
  end

  on_macos do
    on_arm do
      url "https://github.com/udus122/edgeload/releases/download/v0.11.0/edgeload-darwin-arm64.tar.gz"
      sha256 "66b78bf0e3d42a504fe1a64c90bd1dd94f528ff95fad4d095c885dafc2c95d3a"
    end
    on_intel do
      url "https://github.com/udus122/edgeload/releases/download/v0.11.0/edgeload-darwin-x64.tar.gz"
      sha256 "cd6e86a54976265752a6cb440578add64fb415a3feb72342c5d01173174250e2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udus122/edgeload/releases/download/v0.11.0/edgeload-linux-arm64.tar.gz"
      sha256 "aa6fe45b08d764a619721a2568569f013f8bfead67fb3cd8e9ea19950dec277f"
    end
    on_intel do
      url "https://github.com/udus122/edgeload/releases/download/v0.11.0/edgeload-linux-x64.tar.gz"
      sha256 "27047b51beb4843a61dab1edcae29c8ebf053510b4868aa8a067b1e5ccd3ebed"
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
