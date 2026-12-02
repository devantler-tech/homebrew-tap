cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.216.92"
  sha256 arm:          "01bdfceff5c4951b5af1a073526c4cc58b005ff9dde201a2c62e4a196b331df9",
         arm64_linux:  "970c4cf6611f0748f6b9c88d5a5c099a24f19badc42564b1da137cd5dde8c6a3",
         x86_64_linux: "0ee94971d1989ba120c15068e52b147a7fd2be03c83e6239f30c66cd65ea7e58"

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
