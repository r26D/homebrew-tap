class WorkbenchCli < Formula
  desc "Workbench command-line client"
  homepage "https://workbench.r26d.dev"
  version "2026.12.3"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://updates.r26d.dev/apps/workbench/releases/2026.12.3/macos/arm64/tarball/workbench-cli-2026.12.2-macos-arm64.tar.gz"
    sha256 "d37fe9fc1be4b3512c45c2414eb104a9d20d32edfdb01e53c207646d49717ef2"
  else
    url "https://updates.r26d.dev/apps/workbench/releases/2026.12.3/macos/amd64/tarball/workbench-cli-2026.12.2-macos-amd64.tar.gz"
    sha256 "8f44c3b8acb108efcb21a9b20746631b302d48f5a59d8d49263877f66a605b2e"
  end

  def install
    bin.install "bin/workbench"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/workbench --version")
  end
end
