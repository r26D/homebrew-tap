class WorkbenchCli < Formula
  desc "Workbench command-line client"
  homepage "https://workbench.r26d.dev"
  version "2026.12.1"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://updates.r26d.dev/apps/workbench/releases/2026.12.1/macos/arm64/tarball/workbench-cli-2026.12.1-macos-arm64.tar.gz"
    sha256 "fd48f54a9f32983a11dcf39767ec729ad0ef7761da662f2fa48e8513877e1399"
  else
    url "https://updates.r26d.dev/apps/workbench/releases/2026.12.1/macos/amd64/tarball/workbench-cli-2026.12.1-macos-amd64.tar.gz"
    sha256 "db5638ac31039a6e95a1bd224f859895a8e06f0d3167b7bc212aae510069338a"
  end

  def install
    bin.install "bin/workbench"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/workbench --version")
  end
end
