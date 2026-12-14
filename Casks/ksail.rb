# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.218.2"
  sha256 arm:          "538e234534143eeb5fdac14d34eaf8188b6e98f11f7a46759695fa60655d2c28",
         arm64_linux:  "471d95c41156254ade4e9e5e75668bb7241ecb6a99f0bd9ec51bb94e170278fd",
         x86_64_linux: "fcc85772665b09b623ff5758a729c003ab77f8b7a59c3bea6678b0b92246b9a1"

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
