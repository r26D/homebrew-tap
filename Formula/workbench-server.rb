class WorkbenchServer < Formula
  desc "Headless Workbench backend for remote access"
  homepage "https://workbench.r26d.dev"
  version "2026.12.3"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://updates.r26d.dev/apps/workbench/releases/2026.12.3/macos/arm64/tarball/workbench-server-2026.12.2-macos-arm64.tar.gz"
    sha256 "0fa8e49a723e8a26ee53f8f869b563850efdfef3c2d61d450498173f753a5a63"
  else
    url "https://updates.r26d.dev/apps/workbench/releases/2026.12.3/macos/amd64/tarball/workbench-server-2026.12.2-macos-amd64.tar.gz"
    sha256 "af190327604d513b707dafdbe5d60f2fe5787d650cedb292eb295f9c4170efc8"
  end

  depends_on "r26d/tap/workbench-cli"

  def install
    bin.install "bin/workbench-server"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/workbench-server --version")
  end
end
