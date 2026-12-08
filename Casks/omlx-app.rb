cask "omlx-app" do
  version "0.8.6rc1"

  # Choose the correct DMG for the host macOS (Sequoia vs Tahoe)
  if MacOS.version.to_s.start_with?("26")
    sha256 "409b8dfac8374c03332325c8ce4ed34340e07a0a4d6e50b865bddc8774497f1c"
    url "https://github.com/jundot/omlx/releases/download/v0.8.6rc1/oMLX-0.8.6rc1-macos26-27.dmg"
  else
    sha256 "b95174cfd6490c921f8ac684b316613c83ad0093948fa89246853cdcedd916e5"
    url "https://github.com/jundot/omlx/releases/download/v0.8.6rc1/oMLX-0.8.6rc1-macos15-sequoia.dmg"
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
