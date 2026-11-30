cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.216.72"
  sha256 arm:          "978c92349e4a8e87158daae67532707576aebc171e9a368eb677486d2ac6f37d",
         arm64_linux:  "01925ed9e5d861cdef75cba66c16ded43ad4ebeedffb159eb72a94dd8c7af6a6",
         x86_64_linux: "059ee75605b15d6f1556a753a62d5302015c26606328b7d8301b05e6f19de56a"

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
