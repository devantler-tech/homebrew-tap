# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.225.40"
  sha256 arm:          "c7333ceb9bbf40e981527bb22bfa418c6cc07a736d2f0ccf56d823fe39c4a9ee",
         arm64_linux:  "58c8dde2b04666120610f9901a567eb68a29a744fbfd01263c8193e38960f9b7",
         x86_64_linux: "7e594bcc04699b9b14b7b16bcf9ced3a309ee7a1747e7605a73c3ecaf0a4528d"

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
