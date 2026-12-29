# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.230.2"
  sha256 arm:          "9a7f5177c5e99f9d9f3dbacecf1ba57c01b87cb48f842c71c3f97aa6784494d8",
         arm64_linux:  "2cdf4051ac7acbcbf9a42c7141c426558c3127c053775c4a3923aac34ebb3c84",
         x86_64_linux: "33e15c5d9814ca6948b39c895b2c5d929cff1d71acb7c7f508f2fab453df414a"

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
