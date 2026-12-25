# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.225.34"
  sha256 arm:          "f8322501f8ab938582ea1fa2353e18ce6f5d7563dc63b99babcd94bff5c61623",
         arm64_linux:  "8f4f8ff77f99bcc025720c21d5cd6b0697895445cf156ef5f5697eea3d8be305",
         x86_64_linux: "65b23887adf4743884abbe4e5ca1b4c1eb58209fc1c41aaf3e1295fb427f7391"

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
