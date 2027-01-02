cask "omlx-app" do
  version "0.8.10rc1"

  # Choose the correct DMG for the host macOS (Sequoia vs Tahoe)
  if MacOS.version.to_s.start_with?("26")
    sha256 "cb21241bb2a744bd16ca9041c445a36e05f32e7268dbc6aabbe1882a3c91d51e"
    url "https://github.com/jundot/omlx/releases/download/v0.8.10rc1/oMLX-0.8.10rc1-macos26-27.dmg"
  else
    sha256 "47c6a85c974c50ac840d8fcc001219225ca5a98744d0e3f63b4d51825abfb343"
    url "https://github.com/jundot/omlx/releases/download/v0.8.10rc1/oMLX-0.8.10rc1-macos15-sequoia.dmg"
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
