class Edgeload < Formula
  desc "Load testing from your computer or distributed over several regions"
  homepage "https://edgeload.udus.dev"
  version "0.10.2"
  license "MIT"

  bottle do
    root_url "https://github.com/udus122/edgeload/releases/download/v0.10.2"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "ae55e22375b3781ade02d9ea3e6de7f82d2deda85f57219b920e7ae702f89950"
    sha256 cellar: :any_skip_relocation, sonoma: "98c931558a87e5c9e53cbb6d563ff7e526e843ff92123236348d49fce2d3b400"
    sha256 cellar: :any_skip_relocation, arm64_linux: "4e106c03cc4cc69823f4888032db20553e5bdc0637b764fc76b71aff950975d1"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "34c3f750457011ecbf84e6d4ff8350242b89c6fe880061e5a54cdd69a69f304c"
  end

  on_macos do
    on_arm do
      url "https://github.com/udus122/edgeload/releases/download/v0.10.2/edgeload-darwin-arm64.tar.gz"
      sha256 "0146044d8d2ee4abfafd541a0aa21de4b2e3e5058daca9acc9a754b99f7a2a51"
    end
    on_intel do
      url "https://github.com/udus122/edgeload/releases/download/v0.10.2/edgeload-darwin-x64.tar.gz"
      sha256 "aa55528fd0ad750d938c12b536e09407f57da2ebf9563c81ad19b16dbb4494d2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udus122/edgeload/releases/download/v0.10.2/edgeload-linux-arm64.tar.gz"
      sha256 "bb0d0e266431c05a8c270a1a13a3c519a3e223a01a0bdb87298516dec6469914"
    end
    on_intel do
      url "https://github.com/udus122/edgeload/releases/download/v0.10.2/edgeload-linux-x64.tar.gz"
      sha256 "f932493c517204c3cf468b66d685f019552365f8c64a1133c84d8f11bc418bbf"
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
