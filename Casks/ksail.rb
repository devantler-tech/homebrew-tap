cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.217.23"
  sha256 arm:          "74ee9fb27a66b05f8ce55bed632a06a51ffcf2e10b15a2a4d5c8a563f5935a6d",
         arm64_linux:  "71979c50536b119726be351be581ce77b1d46f5c2092f6815f7972b1cc3c407b",
         x86_64_linux: "accc5f85b3b60e9c73f8f2ad48620ba5034eecf3b89c2f257ef377b9f3bd71d6"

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
