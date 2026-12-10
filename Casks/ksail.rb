cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.217.34"
  sha256 arm:          "7991c8fea2b9e93f8290622a2b97d030fec072318ef405d45c985fd80325f6e9",
         arm64_linux:  "bed6578eb63bb64bad5ee241c2e9f468489533bcb7e09c55b2bf7f0e77d73a76",
         x86_64_linux: "2d54cbd2941412e504b9ddd7b9a3defb18216862a21013a3d935bc1bdb9e320b"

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
