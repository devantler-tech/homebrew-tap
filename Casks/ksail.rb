cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.216.95"
  sha256 arm:          "3c741255baad8db7097c1367ed6f5e4030cf4fa4fdc428251a272497f68dc38f",
         arm64_linux:  "76f8f8d4ad2145c5c776de46d47faa6f581aae6861251014eca68dff14ab4823",
         x86_64_linux: "8a81f646436b06b8d79271f48c433c60001dba2e3d13a7617a3bc15ce7137d79"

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
