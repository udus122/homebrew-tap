class Edgeload < Formula
  desc "Load testing from your computer or distributed over several regions"
  homepage "https://edgeload.udus.dev"
  version "0.9.0"
  license "MIT"

  bottle do
    root_url "https://github.com/udus122/edgeload/releases/download/v0.9.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "da2d28267151989b675581f00ac1e35b4b5c45ee5d84d7c415cd6bf539fd38ac"
    sha256 cellar: :any_skip_relocation, sonoma: "b8937f5b64a2a258b2251b4e67d1271534fe8ec892642bd816b5b9177210000d"
    sha256 cellar: :any_skip_relocation, arm64_linux: "5ff36265771121b642e0941f260f93134229cd89c5211b25ee6b3b8277cbd63e"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "26b7af3fedc92bdf6bd5d587b2fad16abb2793b0889808e7d15845ab7f59fc4e"
  end

  on_macos do
    on_arm do
      url "https://github.com/udus122/edgeload/releases/download/v0.9.0/edgeload-darwin-arm64.tar.gz"
      sha256 "51c0fcaa09c9b87c06c0251994ebdd932ca351d67e1b3c41dc2161815a3a04e3"
    end
    on_intel do
      url "https://github.com/udus122/edgeload/releases/download/v0.9.0/edgeload-darwin-x64.tar.gz"
      sha256 "d96d10381ebf21fa3344cc2e37600798714e53abf60af36fdaf88a6d35aee4d1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udus122/edgeload/releases/download/v0.9.0/edgeload-linux-arm64.tar.gz"
      sha256 "ed5922fd6b4ac387c092866b75605681d3ec0b1832537894704368963568145a"
    end
    on_intel do
      url "https://github.com/udus122/edgeload/releases/download/v0.9.0/edgeload-linux-x64.tar.gz"
      sha256 "c0abf7229f9df6b8188a50fa2d986954e0dfb93dd15feff06b7dcc0aa6429daa"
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
