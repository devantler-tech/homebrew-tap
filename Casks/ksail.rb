# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.219.5"
  sha256 arm:          "ddc32d4138aea5b37c57ea3ee8cc4a48d99588c892843b55d675f5fd3561799e",
         arm64_linux:  "b1cd7f4c6275a9f332b40c469e9f3b7ac2320d6d4c0acc23cb8e4c031129933a",
         x86_64_linux: "766af9385d9271d66d6ba8c1f6976ee2fd667fb95f75f6c455ee6fa4fe6ddf51"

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
