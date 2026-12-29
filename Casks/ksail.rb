# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.228.2"
  sha256 arm:          "0738ed985fdf86d44a1f7a30df2ac652f5e9571a2136567cff1a90eb1b110fa9",
         arm64_linux:  "74856e4d9b6b51053bc591dc6ae004d2a629b688958ddb323a4fb9dff20649f5",
         x86_64_linux: "6fa946d058ca1b38ebe023d1f0cf22fd7ed9f30d55f430f44beb78f1de9afca6"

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
