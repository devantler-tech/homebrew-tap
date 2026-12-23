# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.220.3"
  sha256 arm:          "0bbf1e84ff0b3646daf2bda538d17f378a738aa3e878a6389b4940035c57a333",
         arm64_linux:  "fe57102dcdcbd283d768a3f70dc6a45181eb31ca2a1ee06c78e16dc64c775edf",
         x86_64_linux: "b1a0f76a1cd61400af7bb9d5bb6323ebb6db512a0970f8445acf9eaaeef27be9"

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
