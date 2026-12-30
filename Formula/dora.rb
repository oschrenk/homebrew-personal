class Dora < Formula
  desc "Code context CLI for AI agents"
  homepage "https://github.com/butttons/dora"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/butttons/dora/releases/download/v3.2.1/dora-darwin-arm64"
      sha256 "220cad978571db851f3ebf080d2e5bdc2b757e110f5b0bc843b826445ad69fcd"
    end
  end

  def install
    bin.install "dora-darwin-arm64" => "dora"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dora --version")
  end
end
