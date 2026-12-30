class Bellu < Formula
  desc "AI coding agent with security intelligence, in your terminal"
  homepage "https://code.belluai.com"
  version "0.0.57"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dhana0123/bellu-code/releases/download/v0.0.57/bellu-0.0.57-darwin-arm64.tar.gz"
      sha256 "b2abec92b04fdcd281c9b9784029c29c9597ab6c471d954e74b11763e237995a"
    end
    on_intel do
      url "https://github.com/dhana0123/bellu-code/releases/download/v0.0.57/bellu-0.0.57-darwin-x64.tar.gz"
      sha256 "2d4bc56bfe97a00cd9fcd9cadce80785cb198470a83104bab0b102312fb73414"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dhana0123/bellu-code/releases/download/v0.0.57/bellu-0.0.57-linux-arm64.tar.gz"
      sha256 "8695ad425720afcf9980d31e937bcdb45a89a1ea116670006e971a4437a32794"
    end
    on_intel do
      url "https://github.com/dhana0123/bellu-code/releases/download/v0.0.57/bellu-0.0.57-linux-x64.tar.gz"
      sha256 "883265d6af2b6b8d12236641f52c6bc8841926a309a85b6b7cec155767665c96"
    end
  end

  def install
    bin.install "bellu", "bellu-scan"
  end

  test do
    assert_match "Usage: bellu", shell_output("#{bin}/bellu help")
  end
end
