# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "8.0.1"
  sha256 arm:          "c68d92380d319c31c6fe1551cd4813ad12aa7d8abd7ffa5927102559ec45d89c",
         arm64_linux:  "1f565879cfa134bf5c57097bec19d487d4d703b4c5b5edef4a41079b1e889ce7",
         x86_64_linux: "4f7933168d8fbf7ea60f82b6a864bf0fefdc5c556d04770b15d27360fb15b0a7"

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
