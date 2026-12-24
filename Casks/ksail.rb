# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.225.13"
  sha256 arm:          "373c9ae1dbb62101d8998d54e953946b769c6241ed7fba8faef52b608d45b521",
         arm64_linux:  "c0dee1acbe8a49f2695121e9be48fc1483c4eac7b7c54fda8e99987e5f988288",
         x86_64_linux: "009c72f24fb78145922a3e675bdd6c52299fb884dc595b566f9fa0f136e2eee2"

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
