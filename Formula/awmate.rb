class Awmate < Formula
  desc "AWMate (Assistive Workmate) - the coding agent CLI"
  homepage "https://awmate.nxtgensec.org"
  version "2.5.10"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devnxtgensec/awmate/releases/download/v2.5.10/awmate-cli-darwin-arm64"
      sha256 "10ff1f700ddd336866b6cc28a278484644d71ff439e1cd33dcd0058a10d82f51"
    else
      url "https://github.com/devnxtgensec/awmate/releases/download/v2.5.10/awmate-cli-darwin-x64"
      sha256 "7b440d489bdbc5f40539b64219373fb563ee66c670e1b1137244ca8ec8550bd4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/devnxtgensec/awmate/releases/download/v2.5.10/awmate-cli-linux-arm64"
      sha256 "acd4ca117525b2e34155489bfa2a62e5320b7f545338b3278bf26dea8da53347"
    else
      url "https://github.com/devnxtgensec/awmate/releases/download/v2.5.10/awmate-cli-linux-x64"
      sha256 "4663ac6e99f213c073828b0eab89f5e703fa80576e622203f81ec22754365705"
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
