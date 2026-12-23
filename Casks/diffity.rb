cask "diffity" do
  version "0.17.0"
  sha256 "cbbc648ab4b4e09904c63304a242bb805c4a49ce3ec31b978c6041d9a066e8e5"

  url "https://github.com/nilbuild/diffity/releases/download/v#{version}/Diffity_#{version}_universal.dmg"
  name "Diffity"
  desc "Review code changes GitHub-style with Claude Code in the loop"
  homepage "https://github.com/nilbuild/diffity"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Diffity.app"
end
