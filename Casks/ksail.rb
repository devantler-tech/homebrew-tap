# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.218.26"
  sha256 arm:          "1af243a69483fae162dfabc2125822acb8c7137a51ae99d788b43ce4ef978774",
         arm64_linux:  "b6d7247d7b6f7971673802fb67d0c3a320905c7bf6dcabd2c77143ddf902648f",
         x86_64_linux: "f42d3c3ca76b3af3054b3ca24c09a1ba2d10721f8b39ba83db5d7679b23c4bc3"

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
