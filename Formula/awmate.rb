class Awmate < Formula
  desc "AWMate (Assistive Workmate) - the coding agent CLI"
  homepage "https://awmate.nxtgensec.org"
  version "2.5.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devnxtgensec/awmate/releases/download/v2.5.3/awmate-cli-darwin-arm64"
      sha256 "5363956f1598c3de917bef3363f6de15b45e45ce953f4ee7d1ef13b8931e4d90"
    else
      url "https://github.com/devnxtgensec/awmate/releases/download/v2.5.3/awmate-cli-darwin-x64"
      sha256 "886ed56fccfefb8300797cdd75bd53137e570bfd466ffb2bd5accf05839c7843"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/devnxtgensec/awmate/releases/download/v2.5.3/awmate-cli-linux-arm64"
      sha256 "d6e985f7249a9e6183199ac11b8f0fa770ed0ce3a55d5865f0568c7d806df6ce"
    else
      url "https://github.com/devnxtgensec/awmate/releases/download/v2.5.3/awmate-cli-linux-x64"
      sha256 "61e93a7df499afd63d435baedf10488338d0a323b19b9ff91c09a5e3455ba151"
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
