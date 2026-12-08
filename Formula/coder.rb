class Coder < Formula
  desc "Provisions remote development environments via Terraform"
  homepage "https://github.com/coder/coder"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/coder/coder/releases/download/v2.40.1/coder_2.40.1_darwin_arm64.zip"
      sha256 "ca832ca4a393ae5badd56613ecf96b2b093291910ef1126452e400ec3d2b9754"
    else
      url "https://github.com/coder/coder/releases/download/v2.40.1/coder_2.40.1_darwin_amd64.zip"
      sha256 "c4249c27d113343564b3beddf5a510f7f071fe052277d167d39c1d34c7396a07"
    end
  else
    url "https://github.com/coder/coder/releases/download/v2.40.1/coder_2.40.1_linux_amd64.tar.gz"
    sha256 "904ed4ffd982218ba733e06f2a62af96d1d6675fbb8f5758cc24d15db1c53b5e"
  end

  def install
    bin.install "coder"
  end

  test do
    version_output = shell_output("#{bin}/coder version")
    assert_match version.to_s, version_output
    refute_match "AGPL", version_output
    assert_match "Full build", version_output

    assert_match "You are not logged in", shell_output("#{bin}/coder netcheck 2>&1", 1)
    assert_match "postgres://", shell_output("#{bin}/coder server postgres-builtin-url")
  end
end
