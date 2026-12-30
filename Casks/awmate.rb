cask "awmate" do
  arch arm: "arm64", intel: "x64"

  version "2.5.10"
  sha256 arm:   "07288f70d9cef5b5bced6043660e7c126235f2cf8d6f67e540bfc9bdc293a951",
         intel: "be8f610db1743f1a109b2f7184d4defa1afdb08993804fc13388a2f4d285ef19"

  url "https://github.com/devnxtgensec/awmate/releases/download/v2.5.10/awmate-desktop-mac-#{arch}.zip"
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
