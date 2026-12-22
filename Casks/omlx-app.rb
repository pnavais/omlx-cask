cask "omlx-app" do
  version "0.8.8"

  # Choose the correct DMG for the host macOS (Sequoia vs Tahoe)
  if MacOS.version.to_s.start_with?("26")
    sha256 "cfe85a3fd7f022ed467a80c406fa28447befdd90d72889a1d761f0ef5e4614de"
    url "https://github.com/jundot/omlx/releases/download/v0.8.8/oMLX-0.8.8-macos26-27.dmg"
  else
    sha256 "4cb3db5b249fb812f899fea5bbcb99cee7193a025a2e6262a8b1b7226d9f31a5"
    url "https://github.com/jundot/omlx/releases/download/v0.8.8/oMLX-0.8.8-macos15-sequoia.dmg"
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
