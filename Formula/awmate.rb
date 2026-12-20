class Awmate < Formula
  desc "AWMate (Assistive Workmate) - the coding agent CLI"
  homepage "https://awmate.nxtgensec.org"
  version "2.5.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devnxtgensec/awmate/releases/download/v2.5.4/awmate-cli-darwin-arm64"
      sha256 "6fa5e6f610ecd7ca37973fe38e6ca3b94f864093aaf463eef52f11df78bf81e5"
    else
      url "https://github.com/devnxtgensec/awmate/releases/download/v2.5.4/awmate-cli-darwin-x64"
      sha256 "792a5a404246fecbd3ae7e0d13cc025e991eacf1ae65c11e56ccf3a62837658d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/devnxtgensec/awmate/releases/download/v2.5.4/awmate-cli-linux-arm64"
      sha256 "1143de9ed84f1d57183b0d3f6b9b8b3277849ac481339d063e8916b10fac07d3"
    else
      url "https://github.com/devnxtgensec/awmate/releases/download/v2.5.4/awmate-cli-linux-x64"
      sha256 "049220d595ab203cca9e97c51b9d88651e95f4248cae183529a346d294fd4597"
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
