cask "workbench" do
  version "2026.12.3"
  sha256 "00e211b25c5cde9fbff6b7e340e2e50bcbca90ec87086f2705cb6901f4ddce55"
  url "https://updates.r26d.dev/apps/workbench/releases/2026.12.3/macos/arm64/dmg/Workbench_2026.12.2_aarch64.dmg"

  name "Workbench"
  desc "Desktop harness for AI driven software development"
  homepage "https://workbench.r26d.dev"

  app "Workbench.app"
  auto_updates true
end
