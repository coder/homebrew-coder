class Coder < Formula
  desc "Provisions remote development environments via Terraform"
  homepage "https://github.com/coder/coder"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/coder/coder/releases/download/v2.34.24/coder_2.34.24_darwin_arm64.zip"
      sha256 "6c2eef7eb4010673e88e3d258301344f73b75483edc7baa61c54be49a89b4c6c"
    else
      url "https://github.com/coder/coder/releases/download/v2.34.24/coder_2.34.24_darwin_amd64.zip"
      sha256 "d26095281353dddb5a9916e35fd73d71e733b492827f4e03f8e2facf5dfa3f78"
    end
  else
    url "https://github.com/coder/coder/releases/download/v2.34.24/coder_2.34.24_linux_amd64.tar.gz"
    sha256 "0d01ae04bc4019758983035d26f84753e107a2ba2e69642947317c930a5040df"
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
