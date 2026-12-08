class Coder < Formula
  desc "Provisions remote development environments via Terraform"
  homepage "https://github.com/coder/coder"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/coder/coder/releases/download/v2.34.23/coder_2.34.23_darwin_arm64.zip"
      sha256 "2e25e73f67e949bfe888eb3393962b5f75d567d28794f9ab65cfc60cf769f02f"
    else
      url "https://github.com/coder/coder/releases/download/v2.34.23/coder_2.34.23_darwin_amd64.zip"
      sha256 "7854cdbdb772f60b8488f93e5a61d3ceff8331712c23fe97a54c155fb29face5"
    end
  else
    url "https://github.com/coder/coder/releases/download/v2.34.23/coder_2.34.23_linux_amd64.tar.gz"
    sha256 "12d694dba9867bb8d68247f2f94f73119791372b7105fd123e9cfde702a45555"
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
