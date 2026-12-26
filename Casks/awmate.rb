cask "awmate" do
  arch arm: "arm64", intel: "x64"

  version "2.5.4"
  sha256 arm:   "ab60fbd8068309eacb8f0ff41225cf0e3858308845c67430b2055aa4f5b89795",
         intel: "a621d4f7cb672cb621d926913a6563ba0d29464f738da0b8436eaf1138a4ff39"

  url "https://github.com/devnxtgensec/awmate/releases/download/v#{version}/awmate-desktop-mac-#{arch}.zip"
  name "AWMate"
  desc "Assistive Workmate - the AI coding agent desktop app"
  homepage "https://awmate.nxtgensec.org"

  livecheck do
    url "https://github.com/devnxtgensec/awmate/releases/latest"
    regex(%r{/v?(d+(?:.d+)+)/}i)
  end

  app "AWMate.app"

  caveats <<~EOS
    The app is built without a paid Apple certificate. Homebrew installs it without the
    quarantine flag, so it opens normally. If macOS ever shows a warning, right-click
    AWMate.app and choose Open.
  EOS
end
