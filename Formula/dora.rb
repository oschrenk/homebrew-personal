class Dora < Formula
  desc "Code context CLI for AI agents"
  homepage "https://github.com/butttons/dora"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/butttons/dora/releases/download/v3.0.1/dora-darwin-arm64"
      sha256 "8833fb869d1178d911e3e60fc389fe08fa76354e36ae861df24fb3b64a0a5136"
    end
  end

  def install
    bin.install "dora-darwin-arm64" => "dora"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dora --version")
  end
end
