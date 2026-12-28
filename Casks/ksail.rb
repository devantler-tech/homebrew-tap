# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.225.98"
  sha256 arm:          "fb5cd39f1ddf6c5167c0788e9abbf08a925e8afd32f518cee5ecb4e813401ad2",
         arm64_linux:  "e9cbe0e086a902c9a10d8ae0b50928ffd8d4c2d69806640e7cbc7b6b5ecdca89",
         x86_64_linux: "87ed0fdcc1177ad01eb2ff2dfad747eedfff4c0f0521975567b7cc108d2ef657"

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
