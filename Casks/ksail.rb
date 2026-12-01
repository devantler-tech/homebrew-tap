cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.216.78"
  sha256 arm:          "dc36aa79e2919be402feced67bca60b5f4fe3b264ca1ef65a267f5671385c085",
         arm64_linux:  "b10552dcae67ce61d9853fe448fffdc3773d3443d7bc954f8ada864a4648e5a2",
         x86_64_linux: "ac175fc9e5c2a7a3637fc9182ea39232135bdb6bddc668cd70b9a8faefb2eac8"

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
