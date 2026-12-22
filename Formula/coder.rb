class Coder < Formula
  desc "Provisions remote development environments via Terraform"
  homepage "https://github.com/coder/coder"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/coder/coder/releases/download/v2.38.14/coder_2.38.14_darwin_arm64.zip"
      sha256 "a437bced62445615a26837cd616b43f04d257d7439fe7fbd3895c4cdda629f29"
    else
      url "https://github.com/coder/coder/releases/download/v2.38.14/coder_2.38.14_darwin_amd64.zip"
      sha256 "a3c17f28a54780242c5ffd1fb0d37f50f32e270f86361436bdabf9ca82a46a1e"
    end
  else
    url "https://github.com/coder/coder/releases/download/v2.38.14/coder_2.38.14_linux_amd64.tar.gz"
    sha256 "38528869fbf1620c0079bf5d9ee0a8f1c623dd74be4b3df432bc83217372459c"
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
