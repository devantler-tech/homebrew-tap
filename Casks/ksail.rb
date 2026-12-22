# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.220.1"
  sha256 arm:          "691a9dbae0c481ee6d93555f7f811caaebe8f7fdc70a0a531022bdb973828025",
         arm64_linux:  "ced12a27cb2f3c52efc70611f82cd7a5c7ed7bf186e79f1ea6c961cf85694890",
         x86_64_linux: "a408dfd7b3094127977e14f1c1bcf1a5ccd1f16682bf386a8a5590872277b5c6"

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
