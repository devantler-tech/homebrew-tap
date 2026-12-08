cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.217.26"
  sha256 arm:          "d3c26057505b36e1be656ba837a8ee3065664a2d7da0294bcd7fa2d9219af7a6",
         arm64_linux:  "2733c387f3787ad5e659261c524c69ea155e9bc1b163cfe2fd46e2d33200167b",
         x86_64_linux: "62e4076aecdaeed652381088e7cf2bb6d44bfe4fba8a387c06dda27bd5f4e6ef"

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
