cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.216.64"
  sha256 arm:          "1a31b98f82b23f30b8df6762f9d3bb853acdbd82b08fae1c3ad85fd2c8fad7d6",
         arm64_linux:  "443a492d9bc017d19e2aff3f0486a60c6f77796d4cd4b77ee8967505a6e8f791",
         x86_64_linux: "ce02c41a2314e17375724d074aa98d41ec3d8604f3862857383f94a066f60d51"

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
