cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.217.36"
  sha256 arm:          "a028a025a79cff00efa294fce2f38da5fe11264cb87de341de5ecd482828b2a0",
         arm64_linux:  "45ab1285fe9f2037ddeded1a106ba72805eca625ff81dc67e3db7fd68f15a9ee",
         x86_64_linux: "e34ad334f2f44682a4b6d98adcaeebeb754c06b9cbdb9f21b606f20f6e151681"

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
