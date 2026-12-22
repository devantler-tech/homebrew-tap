# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.219.15"
  sha256 arm:          "701e0e23ac6aa642d3791a84e758e3196c3da149b7570540d0608672d3592a55",
         arm64_linux:  "af05e17736b6dd6a1dc2408b71392ea882e35ac0b6a9fb8884f3cdafbe8007cf",
         x86_64_linux: "2729c2cbc552660390dd9a4d6e99533455494d8dd980b3501c6a7c4fbf7dde1b"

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
