cask "collate" do
  version "1.5.0"
  sha256 "fd463f7b6bae497cc05f46eed26311892a4e9bcf2b63faac73b50626b847f614"

  url "https://github.com/Dishant1804/Collate/releases/download/v#{version}/Collate-#{version}-macos-universal.zip"
  name "Collate"
  desc "Git diff viewer"
  homepage "https://github.com/Dishant1804/Collate"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Collate installs its own updates (Settings), so `brew upgrade` leaves it alone.
  auto_updates true
  depends_on macos: :ventura

  app "Collate.app"

  # `collate` from a terminal, the same script the other installers write: on its own or with
  # a folder it opens the app on that repository; with anything else (two files or folders,
  # a patch, `git diff | collate`, flags) it runs the app here and waits for its window.
  postflight_steps do
    mkdir_p "bin", base: :homebrew_prefix
    write_file "bin/collate", <<~SH, base: :homebrew_prefix
      #!/bin/sh
      # Opens Collate: `collate [folder]` on a repository, `collate a b` compares two files or
      # folders, `collate x.patch` or `git diff | collate` reads a patch.
      if [ -t 0 ] && { [ $# -eq 0 ] || { [ $# -eq 1 ] && [ -d "$1" ]; }; }; then
        dir=$(cd "${1:-.}" 2>/dev/null && pwd) || { echo "collate: no such folder: ${1:-.}" >&2; exit 1; }
        exec open -n -a "{{appdir}}/Collate.app" --args "$dir"
      fi
      exec "{{appdir}}/Collate.app/Contents/MacOS/Collate" "$@"
    SH
    set_permissions "bin/collate", "0755", base: :homebrew_prefix
  end

  uninstall_postflight_steps do
    remove "bin/collate", base: :homebrew_prefix, content_contains: "Collate.app"
  end

  zap trash: [
    "~/Library/Application Support/Collate",
    "~/Library/Caches/Collate",
    "~/Library/Preferences/local.collate.diff.plist",
    "~/Library/Saved Application State/local.collate.diff.savedState",
  ]
end
