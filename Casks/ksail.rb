# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.218.21"
  sha256 arm:          "14c0dc1b8405c32a4cbfe2883028d0f6907f03ad6f08b49c166946911ed0f439",
         arm64_linux:  "8dfb60920458d8cbc7a81408e1361f0a68ff88112684aac64ae01ae01f0e1d7b",
         x86_64_linux: "cb98a7726c50a3eda95c0252f92f5fc7b8e617c309e28e69520f39ec53fb892d"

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
