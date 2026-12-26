cask "awmate" do
  arch arm: "arm64", intel: "x64"

  version "2.5.5"
  sha256 arm:   "853b74bfabbefde1cb42095c45f78aa52ecad358b9e06e560b3da508f22723e6",
         intel: "a2b2400ceb43a6554f2e2db6eff9c480393947d06f0973796d3cca8f257eaa1f"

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
