cask "readme" do
  version "1.9"
  sha256 "6a361edcee2ad6834ff96e1212d651ccbe8a0d1990f88e2c46299087e7fb8d2c"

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
