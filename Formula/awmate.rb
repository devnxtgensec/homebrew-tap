class Awmate < Formula
  desc "AWMate (Assistive Workmate) - the coding agent CLI"
  homepage "https://awmate.nxtgensec.org"
  version "2.5.7"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devnxtgensec/awmate/releases/download/v2.5.7/awmate-cli-darwin-arm64"
      sha256 "1a4c09cfac6c2d6242ed86b88a7acf2aeaf7a1b6518b54ecca92b3fb2e79678c"
    else
      url "https://github.com/devnxtgensec/awmate/releases/download/v2.5.7/awmate-cli-darwin-x64"
      sha256 "044f16751c14f95fa5d591b273502ca2033e371f51f04d3a4bbf322b9dfc2d7c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/devnxtgensec/awmate/releases/download/v2.5.7/awmate-cli-linux-arm64"
      sha256 "42597ccadfc3144fa3b631df1a54696672b9293828cb19257003df7f7eb3178a"
    else
      url "https://github.com/devnxtgensec/awmate/releases/download/v2.5.7/awmate-cli-linux-x64"
      sha256 "d2aac15754c61273bfb116b8f54845b711757d944c272c1ffa74c19fd5f7ec14"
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
