# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.220.0"
  sha256 arm:          "f16040a58580801ca6d5fd737f585fc7c6ea8a6017c329a26b6d826b21e2dd43",
         arm64_linux:  "9edd294aeee08d6d34b16b969a16671a2dc1dc9c49a7453ab4873f6469ff4e4e",
         x86_64_linux: "a356af92a1d78d5532a671b33fb4d7f53204de3c129712b3502cefbb8151db2a"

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
