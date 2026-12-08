cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.217.24"
  sha256 arm:          "afb011bd5eab573ae349a5cca6edc814ca742b6aa256648c81bbbed853dab539",
         arm64_linux:  "b589be08f125025d6ab5f5fb922b52c787dcb4f97cb7bf8e27bca1a947fcd354",
         x86_64_linux: "593953d7573950ef9fc118b3986134387f8d1a937409b14276ef514abda48067"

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
