cask "herdofmacs" do
  version "0.14.0"
  sha256 "fad7fd6ac0078c691a762f8bda8d7bd79116fa25a540e5dc63caaf79c96d39a9"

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
  bash_completion "#{appdir}/HerdOfMacs.app/Contents/Resources/completions/herd.bash"
  zsh_completion "#{appdir}/HerdOfMacs.app/Contents/Resources/completions/_herd"
  fish_completion "#{appdir}/HerdOfMacs.app/Contents/Resources/completions/herd.fish"
  # fish loads completions by the program's name.
  fish_completion "#{appdir}/HerdOfMacs.app/Contents/Resources/completions/herd.fish", target: "herdofmacs.fish"

  # The launchd jobs are listed only here: `uninstall launchctl:` also runs on every
  # `brew upgrade`, and would stop the update job that is running it.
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
