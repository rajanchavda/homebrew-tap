cask "readme" do
  version "1.10"
  sha256 "00e191e96a59a2d9c9d672639eb8d504a56e5220f3ad6c4c4df62fe3a4c7fd18"

  url "https://github.com/rajanchavda/readme/releases/download/v#{version}/Readme-#{version}.dmg"
  name "Readme"
  desc "EPUB reader for the Mac"
  homepage "https://github.com/rajanchavda/readme"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Readme.app"

  # The app isn't signed with an Apple developer account, so Gatekeeper would block it.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Readme.app"]
  end

  zap trash: "~/Library/Containers/com.rajanchavda.Readme"
end
