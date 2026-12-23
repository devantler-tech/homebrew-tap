# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.220.4"
  sha256 arm:          "9208ec5735d2547383ad4326eccc8d1caeaa95a9b8126e28e36c8a907e65286c",
         arm64_linux:  "84e30c1f72b5016d3d7189e60420519f8ac7358aa58578354e0de356db63f5f5",
         x86_64_linux: "7d1da75c5ecbf4b60a74b4d1b91fed8abbccffec2c8047b76682dc6fb2b3aa2e"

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
