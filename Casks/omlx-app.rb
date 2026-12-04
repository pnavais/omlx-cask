cask "omlx-app" do
  version "0.8.5"

  # Choose the correct DMG for the host macOS (Sequoia vs Tahoe)
  if MacOS.version.to_s.start_with?("26")
    sha256 "fde2a188deaf4d80ba17a3c1d40723a05db0f90b07a33ddaa030c58d1bd49e39"
    url "https://github.com/jundot/omlx/releases/download/v0.8.5/oMLX-0.8.5-macos26-27.dmg"
  else
    sha256 "ff087eba871e4394dab2427b296c080e93c139c83cb438e8c7d861193b339e5b"
    url "https://github.com/jundot/omlx/releases/download/v0.8.5/oMLX-0.8.5-macos15-sequoia.dmg"
  end

  name "oMLX"
  desc "LLM inference, optimized for your Mac"
  homepage "https://github.com/jundot/omlx"

  app "oMLX.app"

  zap trash: [
    "~/.omlx",
    "~/Library/Application Support/oMLX",
    "~/Library/Logs/oMLX",
  ]

  depends_on macos: :sequoia
end
