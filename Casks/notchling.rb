cask "notchling" do
  version "1.6.0"
  sha256 "e242f1f7734a3952d727a44c831b5560757bdc6b7250469489bcc9017fa39f96"

  url "https://github.com/Fanoflix/notchling-releases/releases/download/v#{version}/Notchling-#{version}.zip"
  name "Notchling"
  desc "Shows which Claude Code session needs you, in the notch"
  homepage "https://github.com/Fanoflix/notchling-releases"

  depends_on macos: :sonoma

  app "Notchling.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args:         ["-dr", "com.apple.quarantine", "#{appdir}/Notchling.app"],
                   must_succeed: false
  end

  uninstall quit: "com.fanoflix.notchling"

  zap script: {
        executable:   "#{Dir.home}/.notchling/bin/notchling-hook",
        args:         ["--disconnect"],
        must_succeed: false,
      },
      trash:  [
        "~/.notchling",
        "~/Library/Preferences/com.fanoflix.notchling.plist",
      ]
end
