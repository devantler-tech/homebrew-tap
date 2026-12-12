cask "world-at-ruin" do
  version "0.177.1"
  sha256 "c18455e97062e8a54047670c131b210c658ae73b7c1778ce74f5c92a1678fd68"

  # No verified: parameter here. brew audit --strict rejects it when
  # the download domain matches the homepage domain, which it does
  # here (both github.com). ksail needs it only because its homepage
  # is a separate site.
  url "https://github.com/devantler-tech/world-at-ruin/releases/download/v#{version}/WorldAtRuin-#{version}-macOS-universal.zip"
  name "World at Ruin"
  desc "Cloud-native MMORPG built almost entirely by agents"
  homepage "https://github.com/devantler-tech/world-at-ruin/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "World at Ruin.app"

  postflight_steps do
    # The build is AD-HOC signed (Godot's built-in codesign, no
    # Developer ID), so Gatekeeper quarantines it on download and it
    # will not launch without this.
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/World at Ruin.app"]
  end

  uninstall quit: "tech.devantler.worldatruin"

  zap trash: "~/Library/Application Support/Godot/app_userdata/World at Ruin"
end
