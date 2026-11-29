cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.216.58"
  sha256 arm:          "2cf50b26a58734a1e8e758acef6172d518fcbd7d5d7c3e3e93b5700f40b1b192",
         arm64_linux:  "209c73a52da5cf64610a6499c55d948cedd34f1675724486946593ccd4f886fd",
         x86_64_linux: "34f71d82938e40d30302628cf2cfda13e58fd5fca527ade79b6c4e597365e681"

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
