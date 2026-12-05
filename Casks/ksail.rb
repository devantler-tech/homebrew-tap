cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.217.13"
  sha256 arm:          "2de80d6071201b0d4412bd7f3576673d15a503f083c8d39f1fc64d4b0f54d997",
         arm64_linux:  "dc1ea7a929ba04bded741557e189e62b0e11ad5c66ee8a47df1cb6bd189a45c7",
         x86_64_linux: "014f0e861fe09f7f7b06b740478829fef4b7651ebedfddc0ddd3d551c7fba7f6"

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
