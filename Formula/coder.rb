class Coder < Formula
  desc "Provisions remote development environments via Terraform"
  homepage "https://github.com/coder/coder"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/coder/coder/releases/download/v2.38.13/coder_2.38.13_darwin_arm64.zip"
      sha256 "31a0480545078853adc7e48fe5e0777f41a3497511538e85bd4979ecbe57aeda"
    else
      url "https://github.com/coder/coder/releases/download/v2.38.13/coder_2.38.13_darwin_amd64.zip"
      sha256 "f9965bae5a42c4cde4334f07199980b633cb62eeb6b979b891339b11e2f86e6b"
    end
  else
    url "https://github.com/coder/coder/releases/download/v2.38.13/coder_2.38.13_linux_amd64.tar.gz"
    sha256 "e95aa5dc5c44d3d6c331f735d356e187efea8477fda1caa7cf29350a5e7917d6"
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
