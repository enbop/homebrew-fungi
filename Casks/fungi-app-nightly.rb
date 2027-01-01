cask "fungi-app-nightly" do
  arch arm: "aarch64", intel: "x86_64"

  version "2027.01.01.134655"
  sha256 arm:   "a2824505f3d23e44f8fde7fc6e6f557c44d354907d423820ce0fb4baed8f2339",
         intel: "d3a80d6eece58c19258d3eab8387b6c9f97490134fe2e3cb23092c94a5fd75e8"

  url "https://github.com/enbop/fungi-app/releases/download/nightly/fungi-app-macos-#{arch}.tar.gz",
      verified: "github.com/enbop/fungi-app/"
  name "Fungi Dev"
  desc "Nightly Flutter desktop app for Fungi"
  homepage "https://github.com/enbop/fungi-app"

  app "Fungi Dev.app"

  postflight do
    system_command "xattr",
                   args: ["-c", "#{appdir}/Fungi Dev.app"]
  end

  zap trash: [
    "~/Library/Application Support/rs.fungi.FungiApp.nightly",
    "~/Library/Preferences/rs.fungi.FungiApp.nightly.plist",
  ]
end
