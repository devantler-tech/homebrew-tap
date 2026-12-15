# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.218.6"
  sha256 arm:          "ff8c6d0e82e0d69f7a40d8dcc5c4fe0631440c37d9859ca11f7e6fd2ff11b215",
         arm64_linux:  "bd0686ff2eb6ef184a10b621303d638d9bb3816ecfc34bfbbbad51da0e1ae339",
         x86_64_linux: "573086b482bd0582d70d057b02d20244222125cbc0e3f08bcb48ac1b5c0c0036"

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
