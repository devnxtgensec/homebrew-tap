cask "awmate" do
  arch arm: "arm64", intel: "x64"

  version "2.5.7"
  sha256 arm:   "4600b1e557f5c85c3010f53171b37835359920520a6dfe2da00bf21bb634c97a",
         intel: "df2023117154cb348e0fb7b625249532d79df7445ff0af132c700b00a27bad59"

  url "https://github.com/devnxtgensec/awmate/releases/download/v#{version}/awmate-desktop-mac-#{arch}.zip"
  name "AWMate"
  desc "Assistive Workmate - the AI coding agent desktop app"
  homepage "https://awmate.nxtgensec.org"

  livecheck do
    url "https://github.com/devnxtgensec/awmate/releases/latest"
    regex(%r{/v?(\d+(?:\.\d+)+)/}i)
  end

  app "AWMate.app"

  caveats <<~EOS
    The app is built without a paid Apple certificate. Homebrew installs it without the
    quarantine flag, so it opens normally. If macOS ever shows a warning, right-click
    AWMate.app and choose Open.
  EOS
end
