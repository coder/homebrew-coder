class Coder < Formula
  desc "Provisions remote development environments via Terraform"
  homepage "https://github.com/coder/coder"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/coder/coder/releases/download/v2.40.2/coder_2.40.2_darwin_arm64.zip"
      sha256 "fa680554857dfd0b4cdfd91bf1c06224c422d7188570d6a60d12c53f89144b68"
    else
      url "https://github.com/coder/coder/releases/download/v2.40.2/coder_2.40.2_darwin_amd64.zip"
      sha256 "a69678364a9e29707022d97111af292feb32f49a5d81516f2e7adf708164c5a9"
    end
  else
    url "https://github.com/coder/coder/releases/download/v2.40.2/coder_2.40.2_linux_amd64.tar.gz"
    sha256 "45cced9f3ee93111ebc88b3d38cf0a0d85b0e3bb83a66c1bea9fa8af55ceda6b"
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
