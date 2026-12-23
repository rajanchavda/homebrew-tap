cask "readme" do
  version "1.11"
  sha256 "d2f7b6e5ec03466ee4fbf449736b93ffabf5a82b92ae177a88e286a99690f899"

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
