# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.218.13"
  sha256 arm:          "ef70fcfed9dc4170ac4c7c2f3d820c843eeb5aeac4ea17170b88c541570c9d16",
         arm64_linux:  "d9bc5e21e9e32a306c3a171e1dddc62fd469d0b350ba32f4f33081e52f362a6e",
         x86_64_linux: "f5386fcead3bf64d264f91809a9acfa19f465bb6463fc68b1473c7603054cd82"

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
