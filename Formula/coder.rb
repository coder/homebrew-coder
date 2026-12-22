class Coder < Formula
  desc "Provisions remote development environments via Terraform"
  homepage "https://github.com/coder/coder"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/coder/coder/releases/download/v2.34.25/coder_2.34.25_darwin_arm64.zip"
      sha256 "d32d733d8fb5217159635ef8a81927021e8df3d77ac7630ff685a1de7b84ab0a"
    else
      url "https://github.com/coder/coder/releases/download/v2.34.25/coder_2.34.25_darwin_amd64.zip"
      sha256 "7c07e00190d99f4a8720cf1f76d0138288b33beb525430992cc39506bb546396"
    end
  else
    url "https://github.com/coder/coder/releases/download/v2.34.25/coder_2.34.25_linux_amd64.tar.gz"
    sha256 "ff7f67e1c0e27c02508aefcddc62e21ba6f054455fc9c7627511c584982aedf6"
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
