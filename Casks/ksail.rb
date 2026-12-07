cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.217.20"
  sha256 arm:          "cd0424c17b58b0b266298aa25037e1fd14d82d6ddfcfd8aeb9763c14b40b2326",
         arm64_linux:  "c8e8900246e57857b6c9f19a57fdd8f7477313f7b558d5ca90d2b917c04414f5",
         x86_64_linux: "6061ee7bc0af99d5627aa810eac5fc94ce40643805c86e09d305e68b62618b56"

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
