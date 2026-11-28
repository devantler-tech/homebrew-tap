cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.216.53"
  sha256 arm:          "9e7ae08bd50b3c2a419592ea7ccb67a2187eef888cd58b582670c563fab5f0a0",
         arm64_linux:  "51457475d8eeb7cd9b8bd03fd3fa0116b1bebac5d347acd5b439dfd0e2e32cba",
         x86_64_linux: "4dfc0e00899e8ae1fc54314ab96f81c03f2e39d6a2e854b9680b72f0f4757d38"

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
