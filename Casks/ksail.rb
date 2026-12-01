cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.216.81"
  sha256 arm:          "6d3f9208527240ae89fc6fa9caa1351ee4c5ebabb6d60da7f62f952499ab7da8",
         arm64_linux:  "db68b4eeb6d2c1a712f29c88794670703faec59c9b3749fbe063c1f068eb5560",
         x86_64_linux: "f49b27e9bb262aca9151ae285cb0394a8ed35e86c26a418945da115d00a36ce1"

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
