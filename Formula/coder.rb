class Coder < Formula
  desc "Provisions remote development environments via Terraform"
  homepage "https://github.com/coder/coder"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/coder/coder/releases/download/v2.40.0/coder_2.40.0_darwin_arm64.zip"
      sha256 "7a150695e8c9b89efa48dbe9f4830760b9047e5d7e36b600a304274d2f32b90b"
    else
      url "https://github.com/coder/coder/releases/download/v2.40.0/coder_2.40.0_darwin_amd64.zip"
      sha256 "9a0278b39f020819e6799e3f771e567234496bea0376b5fa282a735b1c0c365c"
    end
  else
    url "https://github.com/coder/coder/releases/download/v2.40.0/coder_2.40.0_linux_amd64.tar.gz"
    sha256 "9c06db4a22260ecb3cea6aace490ec1bfb1a924d73c2a0bbe8eb085d697af30a"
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
