cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.217.25"
  sha256 arm:          "905e90dda21562c318160b8e3163486101c22e2e865b87211f4f364d2f3ff8c7",
         arm64_linux:  "d60232d90a6771b0160caacf41e948dfa7e68b9658f253eb9e147c7ffbff8f69",
         x86_64_linux: "08cee4ed21777e77d6f9af2c626b817dd996d05898ab2ac0a707dabfd380a327"

  on_macos do
    depends_on arch: :arm64
  end

  url "https://github.com/devantler-tech/ksail/releases/download/v#{version}/ksail_#{version}_#{os}_#{arch}.tar.gz"
  name "ksail"
  desc "CLI tool to manage Kubernetes clusters and workloads"
  homepage "https://ksail.devantler.tech/"

  livecheck do
    url :url
    strategy :github_latest
  end

  binary "ksail"
  bash_completion "completions/ksail.bash"
  zsh_completion "completions/ksail.zsh"
  fish_completion "completions/ksail.fish"

  postflight_steps do
    on_macos do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/ksail"]
    end
  end

  zap :not_required
end
