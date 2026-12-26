class Awmate < Formula
  desc "AWMate (Assistive Workmate) - the coding agent CLI"
  homepage "https://awmate.nxtgensec.org"
  version "2.5.8"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devnxtgensec/awmate/releases/download/v2.5.8/awmate-cli-darwin-arm64"
      sha256 "f6b26ac99a8a7f2ec3418d5bf83490d604b2779003aae4d857e454cbcde388d1"
    else
      url "https://github.com/devnxtgensec/awmate/releases/download/v2.5.8/awmate-cli-darwin-x64"
      sha256 "6d5d84fc15762f15dfbf0d1e22ffa32ebd55f44c6bd2510c873694002e5988de"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/devnxtgensec/awmate/releases/download/v2.5.8/awmate-cli-linux-arm64"
      sha256 "7672958f14b55681dccd44d7cad99a904da5a56bf3da6ff46cefa160f5b995d8"
    else
      url "https://github.com/devnxtgensec/awmate/releases/download/v2.5.8/awmate-cli-linux-x64"
      sha256 "9abde5d43493427630d37a6f43f10195a251d2c7ecada4e6c01c844bac33f4de"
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
