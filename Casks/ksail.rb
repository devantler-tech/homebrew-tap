# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.218.11"
  sha256 arm:          "e75b8f2639daa3b0dae1204052d30c6c4e4206ad84801df1a3e24a76ec304c78",
         arm64_linux:  "9e669cdc4d751e37a0f01a9b70372510cf4c94e0ec8daf21276f745a7a1541a8",
         x86_64_linux: "ef0adf869ecad438409da78ea77bce05ae763300ab3bd43f3a4f5a26f24712a0"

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
