cask "omlx-app" do
  version "0.8.9"

  # Choose the correct DMG for the host macOS (Sequoia vs Tahoe)
  if MacOS.version.to_s.start_with?("26")
    sha256 "a8d48a76ebf0253cea0bbca61ebe8d3c39af0c19877b63ffca7676080a6264f9"
    url "https://github.com/jundot/omlx/releases/download/v0.8.9/oMLX-0.8.9-macos26-27.dmg"
  else
    sha256 "9ba54443d82b6180d3396eb689c098b026a9b15b1eb599d884a0698dd8b8f412"
    url "https://github.com/jundot/omlx/releases/download/v0.8.9/oMLX-0.8.9-macos15-sequoia.dmg"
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
