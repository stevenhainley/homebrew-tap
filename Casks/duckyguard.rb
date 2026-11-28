cask "duckyguard" do
  version "2.2.0"
  sha256 "eecdc382443261e197033eb3d0129f5d3f8698adb3e1d357a0e1a64cf339ff51"

  url "https://github.com/stevenhainley/duckyguard/releases/download/v#{version}/DuckyGuard-#{version}.dmg"
  name "DuckyGuard"
  desc "Blocks BadUSB and keystroke-injection devices by typing rhythm and USB hold"
  homepage "https://github.com/stevenhainley/duckyguard"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :tahoe"
  depends_on arch: :arm64

  app "DuckyGuard.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "#{appdir}/DuckyGuard.app"],
        must_succeed:   false,
        writable_paths: ["DuckyGuard.app"],
        writable_base:  :appdir
  end

  uninstall quit: "co.shindustries.duckyguard"

  zap trash: [
    "~/Library/Application Support/DuckyGuard",
    "~/Library/LaunchAgents/co.shindustries.duckyguard.plist",
  ]

  caveats <<~EOS
    DuckyGuard #{version} is ad-hoc signed (not Apple-notarized yet).

    1. First launch (if macOS prompts to verify):
       Open System Settings -> Privacy & Security -> Security and click "Open Anyway".

    2. Required macOS permissions (prompted on first launch):
       - Input Monitoring: lets DuckyGuard measure keystroke timing (text is kept only for blocked bursts).
       - Accessibility: lets DuckyGuard drop injected keystrokes inside its CGEvent tap and hold newly plugged-in keyboards.

    3. Verify protection:
       Click the menu bar icon -> "Run safe test" (types a harmless non-command string into DuckyGuard's own window and blocks at char 4-5).

    For CLI forensics, Lockdown toggles, OCSF export, and SHA-256 audit verification:
      brew install stevenhainley/tap/duckyguard-cli
  EOS
end
