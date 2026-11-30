cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.216.70"
  sha256 arm:          "49b5947189d49ec1f49066bbfe76eb59ee3e5387a62729987b943ece99a0280a",
         arm64_linux:  "8ed412aef8677a5ba2f60eec4189fc6100b9bbc1628b045cbec944f215615a14",
         x86_64_linux: "d1a3149b31aef002a55f3d63b4765d1bbadeaad9ab1f04ef0a5ac0eb046761b7"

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
