# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.227.1"
  sha256 arm:          "1d96b6c42b99e3adbf593af5e8a0feff50b70dfc2409aea589a0f2a31d3bb789",
         arm64_linux:  "8c3a2c61e5b12db3e11c54e45a195db9c578299c4ce06a69ef4182477a877019",
         x86_64_linux: "d406a4aca5cdbca6dda58ce36f64c33c3d6710db1dcbce301f09c93577b2f010"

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
