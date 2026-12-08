class Coder < Formula
  desc "Provisions remote development environments via Terraform"
  homepage "https://github.com/coder/coder"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/coder/coder/releases/download/v2.38.12/coder_2.38.12_darwin_arm64.zip"
      sha256 "a9355b6d3ffc961a584fc3f78e42526da58682d85ee41aaf86241c736d780260"
    else
      url "https://github.com/coder/coder/releases/download/v2.38.12/coder_2.38.12_darwin_amd64.zip"
      sha256 "295837e14b1aa8cfde5ae55f4ef234345c34eb2eb2ea99d2a2b8a728067de259"
    end
  else
    url "https://github.com/coder/coder/releases/download/v2.38.12/coder_2.38.12_linux_amd64.tar.gz"
    sha256 "c8d980dc7b558cc58340f8fbd3c8ea88706c5d4ea80b46a668b0ff0da79982e0"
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
