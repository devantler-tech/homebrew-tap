# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.224.0"
  sha256 arm:          "2799bfc29668f24e0de64491f61a04ce8ee111adf768f55f1cc03082d3d34cb3",
         arm64_linux:  "e76685be4bcfd848b3a0ec8cd97ef66c26bd9057aa6893023838690ad485830e",
         x86_64_linux: "235cb39dfe8d870247ae9c721189214214420fd764bfcfa64801b46f6e8f49b3"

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
