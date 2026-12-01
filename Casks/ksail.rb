cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.216.77"
  sha256 arm:          "2e8b5109bbe23a9dec810b375a0462d09b32f5c3cdf3cea49639eb256b92add9",
         arm64_linux:  "c2e116119f00a4c76d32d3f2014bf6a826d630947a393f4a540c382d5d9e5a60",
         x86_64_linux: "ecd6ab7de890ee1d01a18578e6661384cea07c56204a95a6b90f56ffe38231a8"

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
