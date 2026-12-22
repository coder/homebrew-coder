class Coder < Formula
  desc "Provisions remote development environments via Terraform"
  homepage "https://github.com/coder/coder"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/coder/coder/releases/download/v2.40.3/coder_2.40.3_darwin_arm64.zip"
      sha256 "8c71e96debd8ce845a576b8519f3802c7a076002efb8d7cb03a4581a15f77724"
    else
      url "https://github.com/coder/coder/releases/download/v2.40.3/coder_2.40.3_darwin_amd64.zip"
      sha256 "101b1b1d00606a2c81737aeead5e758ea126bf5a9bf86d9bf750e8f5be36c2e6"
    end
  else
    url "https://github.com/coder/coder/releases/download/v2.40.3/coder_2.40.3_linux_amd64.tar.gz"
    sha256 "8eeac81e084bf686bbb6a49c520b75270d760cb23d8c80f095ba5c9600cf0f4e"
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
