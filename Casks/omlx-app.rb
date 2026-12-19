cask "omlx-app" do
  version "0.8.7"

  # Choose the correct DMG for the host macOS (Sequoia vs Tahoe)
  if MacOS.version.to_s.start_with?("26")
    sha256 "61cf3c0fceaf49dd9e0c212b01eec222296379a932f7f8014a0f96d7fa3d6131"
    url "https://github.com/jundot/omlx/releases/download/v0.8.7/oMLX-0.8.7-macos26-27.dmg"
  else
    sha256 "ea8a5a989fe841f5c47d120a8bcadce81491608c598dfd7fcad0a96922bb1320"
    url "https://github.com/jundot/omlx/releases/download/v0.8.7/oMLX-0.8.7-macos15-sequoia.dmg"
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
