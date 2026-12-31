cask "herdofmacs" do
  version "0.8.0"
  sha256 "4da75b5e65d7448fb79e35bed06128886db27cf4913ec4e655f98215b4840218"

  url "https://github.com/herdofmacs/herdofmacs/releases/download/v#{version}/HerdOfMacs-#{version}.zip"
  name "HerdOfMacs"
  desc "Monitoring, updates and phone-started agent sessions"
  homepage "https://github.com/herdofmacs/herdofmacs"

  depends_on arch: :arm64
  depends_on cask: "dotsecenv/tap/dotsecenv"
  depends_on macos: :ventura

  app "HerdOfMacs.app"
  binary "#{appdir}/HerdOfMacs.app/Contents/Helpers/herd"
  binary "#{appdir}/HerdOfMacs.app/Contents/Helpers/herd", target: "herdofmacs"

  # The launchd jobs are listed only here: `uninstall launchctl:` also runs on every
  # upgrade, and would stop the update job that is running the upgrade.
  zap launchctl: [
        "com.herdofmacs.bot",
        "com.herdofmacs.compact",
        "com.herdofmacs.healthcheck",
        "com.herdofmacs.tempwatch",
        "com.herdofmacs.update",
      ],
      trash:     [
        "~/.config/herdofmacs",
        "~/.local/share/herdofmacs",
        "~/Library/LaunchAgents/com.herdofmacs.*.plist",
      ]

  caveats <<~EOS
    Run `herd install` once to create the configuration and start the jobs.
  EOS
end
