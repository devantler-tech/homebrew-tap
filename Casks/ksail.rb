# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.223.3"
  sha256 arm:          "7abea23a12b62df4ce52fcd93c0497edc9376e4da3d94537bdfbf01d71be9348",
         arm64_linux:  "7adfd2b6c9deaa656679c27aee5b9a6d0ca3f99e0d3a834a6ddaaedccb7a516d",
         x86_64_linux: "fa9e3e952fe571b491ff691ddbd8215710d64bd87c187f364eb60f2b19f70fb3"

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
