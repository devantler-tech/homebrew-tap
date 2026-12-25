# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.225.19"
  sha256 arm:          "81896b9bf58e414ae8f287fb4a5101883bc1204d253b40b01e0e61df1264d891",
         arm64_linux:  "56ef5cdc5d4ef3599206e0e45316a06e64ea7724a5822158dcbe203a39d68266",
         x86_64_linux: "6ac18e4b249b1a6f68f66cdbf49f734eedb9822c8ef579a319f58e625fe8d1e3"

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
