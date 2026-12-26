# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.225.78"
  sha256 arm:          "6dd9c4b5ecea404dbac3085b1c9b15782637a51a5a9eae21e880dc8ed9f91533",
         arm64_linux:  "647b39580e2dff1974e8310ee15bd971960ef4438dc77366c2b6cd9d5688a215",
         x86_64_linux: "d82fd2564c3bc11ca8522cfe60f45ef32f19812785f18e5fa2930395934e5801"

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
