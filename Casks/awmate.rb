cask "awmate" do
  arch arm: "arm64", intel: "x64"

  version "2.5.9"
  sha256 arm:   "e407c3e1b33274125647364c1a41ce10fcca0f3fddd88fcc84658c430f924968",
         intel: "41a5e3f6b7ff7881a987ccccce64a6447145469d4169bc724e896e90bbba3a2c"

  url "https://github.com/devnxtgensec/awmate/releases/download/v2.5.9/awmate-desktop-mac-#{arch}.zip"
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
