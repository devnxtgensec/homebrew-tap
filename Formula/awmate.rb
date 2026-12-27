class Awmate < Formula
  desc "AWMate (Assistive Workmate) - the coding agent CLI"
  homepage "https://awmate.nxtgensec.org"
  version "2.5.9"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devnxtgensec/awmate/releases/download/v2.5.9/awmate-cli-darwin-arm64"
      sha256 "574dea209dacc0103d449e7e05ae173fbb2814d9e9c2f50ee34a0549b391fb8f"
    else
      url "https://github.com/devnxtgensec/awmate/releases/download/v2.5.9/awmate-cli-darwin-x64"
      sha256 "616d83cc28bc07fa80e254e2708ffe56f4a09ca6cc18e3b5a5eb11501950f840"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/devnxtgensec/awmate/releases/download/v2.5.9/awmate-cli-linux-arm64"
      sha256 "86ee23298ec0f0b5c8a3c25d903c0dc2fdb204711f82683875cb86ad65f0306f"
    else
      url "https://github.com/devnxtgensec/awmate/releases/download/v2.5.9/awmate-cli-linux-x64"
      sha256 "8e4590674abe0f38579c756e16cdfe2f7f492caa635d065cc6840ded75e1124e"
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
