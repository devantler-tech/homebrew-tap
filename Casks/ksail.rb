cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.217.12"
  sha256 arm:          "f01d92bb1385180e3ffa574309c9d6bc16d43512d7c36f78e5f7f200d0e6d4b2",
         arm64_linux:  "9d43864228a4269b0ec3f6a9f2862194c989874edd5d13210a977788037608d2",
         x86_64_linux: "87446089733bb97e63cf6ceb8f03b3e1908397f3d3435471e227a0047c09d55c"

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
