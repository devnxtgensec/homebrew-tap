cask "awmate" do
  arch arm: "arm64", intel: "x64"

  version "2.5.8"
  sha256 arm:   "a78251ff6f2d670b493115d27c290f26ea72d8c25a450f18f00c1a2eb9721c57",
         intel: "390961f6ba1b2a91f17f6ddb0da98f8ce61fe32df0499a548e6b8fe784f35bd9"

  url "https://github.com/devnxtgensec/awmate/releases/download/v2.5.8/awmate-desktop-mac-#{arch}.zip"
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
