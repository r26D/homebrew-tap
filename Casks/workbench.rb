cask "workbench" do
  version "2026.12.1"
  sha256 "39e2168fb2f72a61ed0c16ce94bcb30f0b0fad4a379e9fd0ac9ec4939182fc07"
  url "https://updates.r26d.dev/apps/workbench/releases/2026.12.1/macos/arm64/dmg/Workbench_2026.12.1_aarch64.dmg"

  name "Workbench"
  desc "Desktop harness for AI driven software development"
  homepage "https://workbench.r26d.dev"

  app "Workbench.app"
  auto_updates true
end
