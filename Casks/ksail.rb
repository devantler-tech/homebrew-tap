cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.217.9"
  sha256 arm:          "a72b8366bea6297646d286ffde580ae3fc0e9b415fcd79204d2f2645bf2e97ad",
         arm64_linux:  "45bf53ab088e50499d1f151c49b697c773b6e913c8bcc591bc59b6069e2e9f68",
         x86_64_linux: "0e8395854db58e5bbc39ea346e2bb5ac4cafb5aa9bc16aa988975d1ba11d0d70"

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
