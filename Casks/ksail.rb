cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.216.90"
  sha256 arm:          "aa9cd15889537b3cba4c527e98930dbc65ef12daec58bf3367576ce01258af42",
         arm64_linux:  "1b0e8cb45ba5cf1696d0b348afef27c317faf5f531aefa8e273b903cf232c787",
         x86_64_linux: "bdb72fdcb1a210b03caafd03d448fc74f885e353dcb67568afeaccea277ffa9c"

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
