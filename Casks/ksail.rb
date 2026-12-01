cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.216.83"
  sha256 arm:          "ae7f417d6e1c2a0938dd0bf8393276fc2233ede41b9329baba7f2abf8e8e2e2d",
         arm64_linux:  "eab0827075fd7db76485f6fcb32e590899c084d2e994944abcb1658dcd107bde",
         x86_64_linux: "bc900acd652d7a318cd7e210a066d0a634a0dfbcfe40145d6408c603d4e5da51"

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
