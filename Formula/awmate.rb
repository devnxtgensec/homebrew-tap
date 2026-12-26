class Awmate < Formula
  desc "AWMate (Assistive Workmate) - the coding agent CLI"
  homepage "https://awmate.nxtgensec.org"
  version "2.5.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devnxtgensec/awmate/releases/download/v2.5.5/awmate-cli-darwin-arm64"
      sha256 "d3500181a4cb7bcc5fc6e6761be698c4fe04b7537d9059f6dcc2f93f77f6ab0d"
    else
      url "https://github.com/devnxtgensec/awmate/releases/download/v2.5.5/awmate-cli-darwin-x64"
      sha256 "758630dbd70b2e99a20723472cac53e27ede67ad7d20751121829e5aa178a5e6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/devnxtgensec/awmate/releases/download/v2.5.5/awmate-cli-linux-arm64"
      sha256 "c3c9f9ceb74565df168be55e3eefcab2227937acf0bb346d29758b9469c8795c"
    else
      url "https://github.com/devnxtgensec/awmate/releases/download/v2.5.5/awmate-cli-linux-x64"
      sha256 "2f34be235d88659e344cfcbe63a97148df0a2c82d7812d3448dc5aea90be8cd8"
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
