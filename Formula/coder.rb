class Coder < Formula
  desc "Provisions remote development environments via Terraform"
  homepage "https://github.com/coder/coder"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/coder/coder/releases/download/v2.40.4/coder_2.40.4_darwin_arm64.zip"
      sha256 "878bd1dd6580e93f661cc4f00d7511e6300621385b5f2c758e777d803a2caf7d"
    else
      url "https://github.com/coder/coder/releases/download/v2.40.4/coder_2.40.4_darwin_amd64.zip"
      sha256 "9215c8c35b8c17d6484d4c7eaee650d4f57cdd92cba92ab1f540b7ac7705bb10"
    end
  else
    url "https://github.com/coder/coder/releases/download/v2.40.4/coder_2.40.4_linux_amd64.tar.gz"
    sha256 "37dca976518546702595ae758dbdb9620fcb95ab62ee7951bc0efda009dd3d8a"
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
