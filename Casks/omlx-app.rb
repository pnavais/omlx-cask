cask "omlx-app" do
  version "0.8.10.dev2"

  # Choose the correct DMG for the host macOS (Sequoia vs Tahoe)
  if MacOS.version.to_s.start_with?("26")
    sha256 "a767ff5358d0b8d7ea457a801c3e875e7d41aca8dc3fe946b0d424bbd9c17473"
    url "https://github.com/jundot/omlx/releases/download/v0.8.10.dev2/oMLX-0.8.10.dev2-macos26-27.dmg"
  else
    sha256 "cf7729508ec04b3bad02430ae09851d72bf03aa33bfe5560823154ab559d3432"
    url "https://github.com/jundot/omlx/releases/download/v0.8.10.dev2/oMLX-0.8.10.dev2-macos15-sequoia.dmg"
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
