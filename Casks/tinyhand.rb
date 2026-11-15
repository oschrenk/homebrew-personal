cask "tinyhand" do
  version "1.1.0"
  sha256 "7ada4aa2ff1b2075c0bb9516374dd22dcf0f54fa86aa977cfa8e6769adbc4702"

  url "https://github.com/nilbuild/tinyhand/releases/download/v#{version}/TinyHand-#{version}.dmg"
  name "TinyHand"
  desc "Tiny hand on a stick that points at things on your screen"
  homepage "https://tinyhand.app"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "TinyHand.app"
end
