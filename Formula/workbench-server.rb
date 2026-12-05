class WorkbenchServer < Formula
  desc "Headless Workbench backend for remote access"
  homepage "https://workbench.r26d.dev"
  version "2026.12.1"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://updates.r26d.dev/apps/workbench/releases/2026.12.1/macos/arm64/tarball/workbench-server-2026.12.1-macos-arm64.tar.gz"
    sha256 "5b3d92a26cfd7d6ae287a63eaf647786cef61ae909e85be6dc58d6a06b549f32"
  else
    url "https://updates.r26d.dev/apps/workbench/releases/2026.12.1/macos/amd64/tarball/workbench-server-2026.12.1-macos-amd64.tar.gz"
    sha256 "a541fd25d4608e2cc02c62c0a49609feb48cfb1c7f0357cafb6a765a81713395"
  end

  depends_on "r26d/tap/workbench-cli"

  def install
    bin.install "bin/workbench-server"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/workbench-server --version")
  end
end
