class Edgeload < Formula
  desc "Load testing from your computer or distributed over several regions"
  homepage "https://edgeload.udus.dev"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/udus122/edgeload/releases/download/v0.8.0/edgeload-darwin-arm64.tar.gz"
      sha256 "114a50bba0b586ef477e536ae84569f1fe1d70d850687012b27f4cae30dae762"
    end
    on_intel do
      url "https://github.com/udus122/edgeload/releases/download/v0.8.0/edgeload-darwin-x64.tar.gz"
      sha256 "b82d27a49c859c92f2b0e384af8798b7721c16e084de6e8df4b3deff2c0020a8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udus122/edgeload/releases/download/v0.8.0/edgeload-linux-arm64.tar.gz"
      sha256 "386529d3770423204b83a0e3aca594d0029fcb6d7de554864e9ff7bb5f7fb5a0"
    end
    on_intel do
      url "https://github.com/udus122/edgeload/releases/download/v0.8.0/edgeload-linux-x64.tar.gz"
      sha256 "0305025619c10feea5f783cdffc079ca285ae1062e4872abe8fc34d5851bfadd"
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
