class Awmate < Formula
  desc "AWMate (Assistive Workmate) - the coding agent CLI"
  homepage "https://awmate.nxtgensec.org"
  version "2.5.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devnxtgensec/awmate/releases/download/v2.5.2/awmate-cli-darwin-arm64"
      sha256 "72a6fc7daf974798a95ce64cdd3b2eebff68ba92e0f2787462c149414081add7"
    else
      url "https://github.com/devnxtgensec/awmate/releases/download/v2.5.2/awmate-cli-darwin-x64"
      sha256 "edac493c9bf0d4e28d29a66fdb2e897958755f4eade039d7b6f908c7326959ca"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/devnxtgensec/awmate/releases/download/v2.5.2/awmate-cli-linux-arm64"
      sha256 "1bcf2296124f7b8ba929db85ea5228e0668f2925210ff801620fadecd1f17cfe"
    else
      url "https://github.com/devnxtgensec/awmate/releases/download/v2.5.2/awmate-cli-linux-x64"
      sha256 "25f863651033f651d2aa0089474c8b8ace68d420350eeae2dd9c4f1bb1e1c752"
    end
  end

  def install
    bin.install "awmate-cli-darwin-arm64" => "awmate" if OS.mac? && Hardware::CPU.arm?
    bin.install "awmate-cli-darwin-x64" => "awmate" if OS.mac? && Hardware::CPU.intel?
    bin.install "awmate-cli-linux-arm64" => "awmate" if OS.linux? && Hardware::CPU.arm?
    bin.install "awmate-cli-linux-x64" => "awmate" if OS.linux? && Hardware::CPU.intel?
  end

  def caveats
    <<~EOS
      Run 'awmate' once to sign in and start your daily free usage.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/awmate --version")
  end
end
