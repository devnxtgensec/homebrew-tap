class Awmate < Formula
  desc "AWMate (Assistive Workmate) - the coding agent CLI"
  homepage "https://awmate.nxtgensec.org"
  version "2.5.6"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devnxtgensec/awmate/releases/download/v2.5.6/awmate-cli-darwin-arm64"
      sha256 "4e35138929fb3b794b5808964dfb552c69a27237000817f0a143166c2f3dd9d6"
    else
      url "https://github.com/devnxtgensec/awmate/releases/download/v2.5.6/awmate-cli-darwin-x64"
      sha256 "f7a02f6a7f7079bfa51b9f89e86c435ec5ce652f85c6e2cefc8fa885df12a1f7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/devnxtgensec/awmate/releases/download/v2.5.6/awmate-cli-linux-arm64"
      sha256 "d6715bf13a07f08867c1abab66c16faccf137acdee2afb6b76e38bfdf177142b"
    else
      url "https://github.com/devnxtgensec/awmate/releases/download/v2.5.6/awmate-cli-linux-x64"
      sha256 "c0873a56702455eb3432f11b8f8cd586fb2f4d870a1a587937f284030e704116"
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
