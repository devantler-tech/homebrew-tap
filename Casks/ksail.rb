cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.217.0"
  sha256 arm:          "540f3ec89d5bea2787720bebe6dcbaa025024c8ab8bf64f0e6d8b7a1de67651c",
         arm64_linux:  "90a9cfcbe3a2658a017692fbcdadfc72ac0cc300ddf83e6ebb3cfaa86ab6185d",
         x86_64_linux: "bf6e64cf2cb0fb0503a4813347ba67ece64078b88f4f05a0857bab048f75cf46"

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
