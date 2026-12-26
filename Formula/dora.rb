class Dora < Formula
  desc "Code context CLI for AI agents"
  homepage "https://github.com/butttons/dora"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/butttons/dora/releases/download/v3.1.0/dora-darwin-arm64"
      sha256 "94ff93710290d4ba903a2caad1099712a5e22a2c2c386d618e517ffbef897ad0"
    end
  end

  def install
    bin.install "dora-darwin-arm64" => "dora"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dora --version")
  end
end
