# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.225.38"
  sha256 arm:          "81714a5272a7d5b3a9306265d22fd74c060ec3da7cb1e726064e9edc8d56915b",
         arm64_linux:  "e3ea59e0f69bd371abe6e596ed0c4aa87e2b196b5ce98a0c639362fb3a734cdb",
         x86_64_linux: "c5fb69f57f244d31949fd2d4c29719399fb48f8e7e7ed6ab0f04a4acbc8d903d"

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
